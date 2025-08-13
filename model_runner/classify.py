import os
import json
import subprocess
import pandas as pd
from transformers import AutoTokenizer, AutoModelForCausalLM
from collections import Counter
import torch

#CONFIGURAÇÕES
MODEL = "Qwen/Qwen3-4B-Instruct-2507"
AST_DIR = "deobfuscation_output"
OUTPUT_CSV = "classification_results.csv"

#Caminhos WABT
WABT_PATH = "/home/ppgi/wabt/build"
WAT2WASM = os.path.join(WABT_PATH, "wat2wasm")
WAST2JSON = os.path.join(WABT_PATH, "wast2json")
os.environ["PATH"] += os.pathsep + WABT_PATH

#CARREGAR MODELO 
tokenizer = AutoTokenizer.from_pretrained(MODEL)
model = AutoModelForCausalLM.from_pretrained(
    MODEL,
    torch_dtype="auto",
    device_map="auto"
)

#FUNÇÕES DE RESUMO 
HASH_NAMES = {"sha256","sha1","keccak","blake2","argon2","scrypt","cryptonight","randomx","yescrypt","groestl","lyra2","argon","argon2id"}
POOL_HINTS = {"stratum","wss","ws","mining","pool","submit","nonce","job","difficulty"}

def topk(seq, k=30):
    from collections import Counter
    c = Counter(seq)
    return [{"item": s, "count": n} for s,n in c.most_common(k)]

def summarize_js_ast(ast):
    idents, calls, strings = [], [], []

    def walk(n):
        if isinstance(n, dict):
            t = n.get("type")
            if t == "Identifier" and "name" in n:
                idents.append(n["name"].lower())
            if t == "Literal":
                v = n.get("value")
                if isinstance(v, str):
                    strings.append(v.lower())
            if t == "CallExpression":
                callee = n.get("callee", {})
                if isinstance(callee, dict) and callee.get("type") == "Identifier":
                    calls.append(callee.get("name","").lower())
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for x in n:
                walk(x)

    walk(ast)
    hash_hits = [x for x in idents+calls if any(h in x for h in HASH_NAMES)]
    pool_hits = [s for s in strings if any(h in s for h in POOL_HINTS)]
    return {
        "type": "js",
        "tokens_top_idents": topk(idents, 50),
        "tokens_top_calls": topk(calls, 50),
        "signals": {
            "hash_hits": list(set(hash_hits)),
            "pool_string_hits": list(set(pool_hits))
        }
    }

def summarize_wasm_ast(ast):
    opcodes, func_names, strings = [], [], []

    def walk(n):
        if isinstance(n, dict):
            k = n.get("type") or n.get("kind")
            if k:
                opcodes.append(k.lower())
            if "name" in n and isinstance(n["name"], str):
                func_names.append(n["name"].lower())
            if k == "Data" and isinstance(n.get("data"), str):
                strings.append(n["data"].lower())
            for v in n.values():
                walk(v)
        elif isinstance(n, list):
            for x in n:
                walk(x)

    walk(ast)
    bit_ops = [x for x in opcodes if any(b in x for b in ["xor","rotl","rotr"])]
    return {
        "type": "wasm",
        "opcodes_top": topk(opcodes, 80),
        "func_names_top": topk(func_names, 50),
        "signals": {
            "bit_ops": list(set(bit_ops)),
            "hash_name_hits": [f for f in func_names if any(h in f for h in HASH_NAMES)],
        }
    }

# FUNÇÃO DE CLASSIFICAÇÃO
SYSTEM = "Você é um analisador estático. Classifique o resumo do AST como 'minerador' ou 'legitimo'."
GUIDE = """Responda apenas em JSON:
{
  "label": "minerador" | "legitimo",
  "confidence": 0.0-1.0,
  "signals": ["evidencias"],
  "notes": "breve justificativa"
}"""

def ask_llm(summary_dict):
    messages = [
        {"role": "system", "content": SYSTEM},
        {"role": "user", "content": GUIDE},
        {"role": "user", "content": json.dumps(summary_dict, ensure_ascii=False)}
    ]
    text = tokenizer.apply_chat_template(messages, tokenize=False, add_generation_prompt=True)
    inputs = tokenizer([text], return_tensors="pt").to(model.device)
    gen_ids = model.generate(**inputs, max_new_tokens=512, do_sample=False)  # <-- desativa sampling
    output = tokenizer.decode(gen_ids[0][len(inputs.input_ids[0]):], skip_special_tokens=True).strip()
    start, end = output.find("{"), output.rfind("}")
    if start != -1 and end != -1:
        output = output[start:end+1]
    return json.loads(output)

#LOOP DE PROCESSAMENTO 
results = []

for root, _, files in os.walk(AST_DIR):
    for fname in files:
        fpath = os.path.join(root, fname)
        try:
            if fname.endswith(".json"):
                with open(fpath, "r", encoding="utf-8") as f:
                    ast = json.load(f)
                summary = summarize_js_ast(ast)

            elif fname.endswith(".wat"):
                wasm_bin = fpath.replace(".wat", ".wasm")
                json_out = fpath.replace(".wat", ".wasm.json")
                try:
                    subprocess.run([WAT2WASM, fpath, "-o", wasm_bin], check=True)
                    subprocess.run([WAST2JSON, fpath, "-o", json_out], check=True)
                except subprocess.CalledProcessError as e:
                    print(f"[ERRO] {fname}: falha na conversão WAT → WASM/JSON ({e})")
                    continue 
                with open(json_out, "r", encoding="utf-8") as f:
                    ast = json.load(f)
                summary = summarize_wasm_ast(ast)

            else:
                continue

            result = ask_llm(summary)
            results.append({
                "file": fname,
                "type": summary["type"],
                "label": result.get("label"),
                "confidence": result.get("confidence"),
                "signals": result.get("signals"),
                "notes": result.get("notes")
            })
        except Exception as e:
            print(f"[ERRO] {fname}: {e}")

pd.DataFrame(results).to_csv(OUTPUT_CSV, index=False)
print(f"[OK] Resultados salvos em {OUTPUT_CSV}")
