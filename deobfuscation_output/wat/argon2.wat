(module
  (type (;0;) (func (result i32)))
  (type (;1;) (func (param i32 i32) (result i32)))
  (type (;2;) (func (param i32 i32 i32) (result i32)))
  (type (;3;) (func (param i32)))
  (type (;4;) (func (param i32) (result i32)))
  (type (;5;) (func (param i32 i32)))
  (type (;6;) (func (param i32) (result i64)))
  (type (;7;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;8;) (func (param i32 i64)))
  (type (;9;) (func (param i32 i32 i32 i32 i32 i32) (result i32)))
  (type (;10;) (func (param i64 i32) (result i64)))
  (type (;11;) (func (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)))
  (type (;12;) (func (param i32 i32 i32)))
  (type (;13;) (func (param i64 i64) (result i64)))
  (type (;14;) (func))
  (import "env" "DYNAMICTOP_PTR" (global (;0;) i32))
  (import "env" "STACKTOP" (global (;1;) i32))
  (import "env" "STACK_MAX" (global (;2;) i32))
  (import "env" "enlargeMemory" (func (;0;) (type 0)))
  (import "env" "getTotalMemory" (func (;1;) (type 0)))
  (import "env" "abortOnCannotGrowMemory" (func (;2;) (type 0)))
  (import "env" "_pthread_join" (func (;3;) (type 1)))
  (import "env" "_emscripten_memcpy_big" (func (;4;) (type 2)))
  (import "env" "___setErrNo" (func (;5;) (type 3)))
  (import "env" "memory" (memory (;0;) 256 32767))
  (import "env" "table" (table (;0;) 0 0 funcref))
  (import "env" "memoryBase" (global (;3;) i32))
  (import "env" "tableBase" (global (;4;) i32))
  (global (;5;) (mut i32) global.get 0)
  (global (;6;) (mut i32) global.get 1)
  (global (;7;) (mut i32) global.get 2)
  (global (;8;) (mut i32) i32.const 0)
  (global (;9;) (mut i32) i32.const 0)
  (global (;10;) (mut i32) i32.const 0)
  (export "_sbrk" (func 64))
  (export "getTempRet0" (func 12))
  (export "_free" (func 59))
  (export "runPostSets" (func 63))
  (export "setTempRet0" (func 11))
  (export "establishStackSpace" (func 9))
  (export "_argon2_error_message" (func 32))
  (export "_memset" (func 65))
  (export "_malloc" (func 58))
  (export "_emscripten_get_global_libc" (func 61))
  (export "_memcpy" (func 66))
  (export "stackAlloc" (func 6))
  (export "setThrew" (func 10))
  (export "_argon2_hash" (func 31))
  (export "stackRestore" (func 8))
  (export "stackSave" (func 7))
  (func (;6;) (type 4) (param i32) (result i32)
    (local i32)
    global.get 6
    local.set 1
    global.get 6
    local.get 0
    i32.add
    global.set 6
    global.get 6
    i32.const 15
    i32.add
    i32.const -16
    i32.and
    global.set 6
    local.get 1
  )
  (func (;7;) (type 0) (result i32)
    global.get 6
  )
  (func (;8;) (type 3) (param i32)
    local.get 0
    global.set 6
  )
  (func (;9;) (type 5) (param i32 i32)
    local.get 0
    global.set 6
    local.get 1
    global.set 7
  )
  (func (;10;) (type 5) (param i32 i32)
    global.get 8
    i32.eqz
    if ;; label = @1
      local.get 0
      global.set 8
      local.get 1
      global.set 9
    end
  )
  (func (;11;) (type 3) (param i32)
    local.get 0
    global.set 10
  )
  (func (;12;) (type 0) (result i32)
    global.get 10
  )
  (func (;13;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i64)
    local.get 0
    i32.eqz
    local.get 1
    i32.eqz
    i32.or
    if (result i32) ;; label = @1
      i32.const -1
    else
      local.get 0
      call 14
      i32.const 0
      local.set 2
      loop ;; label = @2
        local.get 1
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        call 15
        local.set 4
        local.get 0
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        local.get 3
        i64.load
        local.get 4
        i64.xor
        i64.store
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        i32.const 8
        i32.ne
        br_if 0 (;@2;)
      end
      local.get 0
      local.get 1
      i32.load8_u
      i32.store offset=228
      i32.const 0
    end
    local.tee 0
  )
  (func (;14;) (type 3) (param i32)
    local.get 0
    i32.const 64
    i32.add
    i32.const 0
    i32.const 176
    call 65
    drop
    local.get 0
    i32.const 1024
    i64.load
    i64.store
    local.get 0
    i32.const 1032
    i64.load
    i64.store offset=8
    local.get 0
    i32.const 1040
    i64.load
    i64.store offset=16
    local.get 0
    i32.const 1048
    i64.load
    i64.store offset=24
    local.get 0
    i32.const 1056
    i64.load
    i64.store offset=32
    local.get 0
    i32.const 1064
    i64.load
    i64.store offset=40
    local.get 0
    i32.const 1072
    i64.load
    i64.store offset=48
    local.get 0
    i32.const 1080
    i64.load
    i64.store offset=56
  )
  (func (;15;) (type 6) (param i32) (result i64)
    local.get 0
    i64.load align=1
  )
  (func (;16;) (type 1) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 6
    local.set 3
    global.get 6
    i32.const 64
    i32.add
    global.set 6
    local.get 3
    local.set 2
    local.get 0
    if (result i32) ;; label = @1
      local.get 1
      i32.const -1
      i32.add
      i32.const 63
      i32.gt_u
      if (result i32) ;; label = @2
        local.get 0
        call 17
        i32.const -1
      else
        local.get 2
        local.get 1
        i32.store8
        local.get 2
        i32.const 0
        i32.store8 offset=1
        local.get 2
        i32.const 1
        i32.store8 offset=2
        local.get 2
        i32.const 1
        i32.store8 offset=3
        local.get 2
        i32.const 4
        i32.add
        local.tee 1
        i64.const 0
        i64.store align=1
        local.get 1
        i64.const 0
        i64.store offset=8 align=1
        local.get 1
        i64.const 0
        i64.store offset=16 align=1
        local.get 1
        i64.const 0
        i64.store offset=24 align=1
        local.get 1
        i64.const 0
        i64.store offset=32 align=1
        local.get 1
        i64.const 0
        i64.store offset=40 align=1
        local.get 1
        i64.const 0
        i64.store offset=48 align=1
        local.get 1
        i32.const 0
        i32.store offset=56 align=1
        local.get 0
        local.get 2
        call 13
      end
    else
      i32.const -1
    end
    local.set 0
    local.get 3
    global.set 6
    local.get 0
  )
  (func (;17;) (type 3) (param i32)
    local.get 0
    i32.const 240
    call 20
    local.get 0
    call 24
  )
  (func (;18;) (type 7) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 6
    local.set 6
    global.get 6
    i32.const 192
    i32.add
    global.set 6
    local.get 6
    i32.const 128
    i32.add
    local.set 4
    local.get 6
    local.set 5
    block (result i32) ;; label = @1
      local.get 0
      if (result i32) ;; label = @2
        local.get 1
        i32.const -1
        i32.add
        i32.const 63
        i32.gt_u
        if ;; label = @3
          local.get 0
          call 17
          i32.const -1
          br 2 (;@1;)
        end
        local.get 2
        i32.eqz
        local.get 3
        i32.const -1
        i32.add
        i32.const 63
        i32.gt_u
        i32.or
        if ;; label = @3
          local.get 0
          call 17
          i32.const -1
          br 2 (;@1;)
        end
        local.get 4
        local.get 1
        i32.store8
        local.get 4
        local.get 3
        i32.store8 offset=1
        local.get 4
        i32.const 1
        i32.store8 offset=2
        local.get 4
        i32.const 1
        i32.store8 offset=3
        local.get 4
        i32.const 4
        i32.add
        local.tee 1
        i64.const 0
        i64.store align=1
        local.get 1
        i64.const 0
        i64.store offset=8 align=1
        local.get 1
        i64.const 0
        i64.store offset=16 align=1
        local.get 1
        i64.const 0
        i64.store offset=24 align=1
        local.get 1
        i64.const 0
        i64.store offset=32 align=1
        local.get 1
        i64.const 0
        i64.store offset=40 align=1
        local.get 1
        i64.const 0
        i64.store offset=48 align=1
        local.get 1
        i32.const 0
        i32.store offset=56 align=1
        local.get 0
        local.get 4
        call 13
        i32.const 0
        i32.lt_s
        if (result i32) ;; label = @3
          local.get 0
          call 17
          i32.const -1
        else
          local.get 5
          local.get 3
          i32.add
          i32.const 0
          i32.const 0
          i32.const 128
          local.get 3
          i32.sub
          local.get 3
          i32.const 127
          i32.gt_u
          select
          call 65
          drop
          local.get 5
          local.get 2
          local.get 3
          call 66
          drop
          local.get 0
          local.get 5
          i32.const 128
          call 19
          drop
          local.get 5
          i32.const 128
          call 20
          i32.const 0
        end
      else
        i32.const -1
      end
    end
    local.set 0
    local.get 6
    global.set 6
    local.get 0
  )
  (func (;19;) (type 2) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 2
    if (result i32) ;; label = @1
      local.get 0
      i32.eqz
      local.get 1
      i32.eqz
      i32.or
      if (result i32) ;; label = @2
        i32.const -1
      else
        local.get 0
        i64.load offset=80
        i64.const 0
        i64.eq
        if (result i32) ;; label = @3
          local.get 0
          i32.const 96
          i32.add
          local.get 0
          i32.const 224
          i32.add
          local.tee 5
          i32.load
          local.tee 3
          local.get 2
          i32.add
          local.tee 7
          i32.const 128
          i32.gt_u
          if (result i32) ;; label = @4
            local.get 0
            i32.const 96
            i32.add
            local.get 3
            i32.add
            local.get 1
            i32.const 128
            local.get 3
            i32.sub
            local.tee 6
            call 66
            drop
            local.get 0
            i64.const 128
            call 21
            local.get 0
            local.get 0
            i32.const 96
            i32.add
            call 22
            local.get 5
            i32.const 0
            i32.store
            local.get 1
            local.get 6
            i32.add
            local.set 4
            local.get 2
            local.get 6
            i32.sub
            local.tee 2
            i32.const 128
            i32.gt_u
            if (result i32) ;; label = @5
              local.get 7
              i32.const -257
              i32.add
              i32.const -128
              i32.and
              local.tee 6
              i32.const 256
              i32.add
              local.get 3
              i32.sub
              local.set 3
              loop ;; label = @6
                local.get 0
                i64.const 128
                call 21
                local.get 0
                local.get 4
                call 22
                local.get 4
                i32.const 128
                i32.add
                local.set 4
                local.get 2
                i32.const -128
                i32.add
                local.tee 2
                i32.const 128
                i32.gt_u
                br_if 0 (;@6;)
              end
              local.get 7
              i32.const -256
              i32.add
              local.get 6
              i32.sub
              local.set 2
              local.get 1
              local.get 3
              i32.add
              local.set 1
              local.get 5
              i32.load
            else
              local.get 4
              local.set 1
              i32.const 0
            end
          else
            local.get 3
          end
          local.tee 4
          i32.add
          local.get 1
          local.get 2
          call 66
          drop
          local.get 5
          local.get 5
          i32.load
          local.get 2
          i32.add
          i32.store
          i32.const 0
        else
          i32.const -1
        end
      end
    else
      i32.const 0
    end
    local.tee 0
  )
  (func (;20;) (type 5) (param i32 i32)
    local.get 0
    i32.const 0
    local.get 1
    call 65
    drop
  )
  (func (;21;) (type 8) (param i32 i64)
    (local i32 i64)
    local.get 0
    i32.const 64
    i32.add
    local.tee 2
    i64.load
    local.get 1
    i64.add
    local.set 3
    local.get 2
    local.get 3
    i64.store
    local.get 0
    i32.const 72
    i32.add
    local.tee 0
    local.get 3
    local.get 1
    i64.lt_u
    i64.extend_i32_u
    local.get 0
    i64.load
    i64.add
    i64.store
  )
  (func (;22;) (type 5) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 6
    local.set 5
    global.get 6
    i32.const 256
    i32.add
    global.set 6
    local.get 5
    i32.const 128
    i32.add
    local.set 3
    local.get 5
    local.set 2
    i32.const 0
    local.set 4
    loop ;; label = @1
      local.get 3
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      local.get 1
      local.get 4
      i32.const 3
      i32.shl
      i32.add
      call 15
      i64.store
      local.get 4
      i32.const 1
      i32.add
      local.tee 4
      i32.const 16
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 0
    i64.load
    i64.store
    local.get 2
    local.get 0
    i64.load offset=8
    i64.store offset=8
    local.get 2
    local.get 0
    i64.load offset=16
    i64.store offset=16
    local.get 2
    local.get 0
    i64.load offset=24
    i64.store offset=24
    local.get 2
    local.get 0
    i64.load offset=32
    i64.store offset=32
    local.get 2
    local.get 0
    i64.load offset=40
    i64.store offset=40
    local.get 2
    local.get 0
    i64.load offset=48
    i64.store offset=48
    local.get 2
    local.get 0
    i64.load offset=56
    i64.store offset=56
    local.get 2
    i32.const 64
    i32.add
    local.tee 4
    i64.const 7640891576956012808
    i64.store
    local.get 2
    i32.const 72
    i32.add
    local.tee 6
    i64.const -4942790177534073029
    i64.store
    local.get 2
    i32.const 80
    i32.add
    local.tee 7
    i64.const 4354685564936845355
    i64.store
    local.get 2
    i32.const 88
    i32.add
    local.tee 8
    i64.const -6534734903238641935
    i64.store
    local.get 2
    i32.const 96
    i32.add
    local.tee 9
    local.get 0
    i64.load offset=64
    i64.const 5840696475078001361
    i64.xor
    local.tee 20
    i64.store
    local.get 2
    i32.const 104
    i32.add
    local.tee 10
    local.get 0
    i64.load offset=72
    i64.const -7276294671716946913
    i64.xor
    local.tee 24
    i64.store
    local.get 2
    i32.const 112
    i32.add
    local.tee 11
    local.get 0
    i64.load offset=80
    i64.const 2270897969802886507
    i64.xor
    local.tee 21
    i64.store
    local.get 2
    i32.const 120
    i32.add
    local.tee 12
    local.get 0
    i64.load offset=88
    i64.const 6620516959819538809
    i64.xor
    local.tee 28
    i64.store
    i32.const 0
    local.set 1
    local.get 2
    i32.const 48
    i32.add
    local.tee 13
    i64.load
    local.set 22
    local.get 2
    i32.const 16
    i32.add
    local.tee 14
    i64.load
    local.set 29
    i64.const 4354685564936845355
    local.set 34
    local.get 2
    i32.const 56
    i32.add
    local.tee 15
    i64.load
    local.set 25
    local.get 2
    i32.const 24
    i32.add
    local.tee 16
    i64.load
    local.set 30
    i64.const -6534734903238641935
    local.set 31
    local.get 2
    i32.const 32
    i32.add
    local.tee 17
    i64.load
    local.set 26
    local.get 2
    i64.load
    local.set 27
    i64.const 7640891576956012808
    local.set 32
    local.get 2
    i32.const 40
    i32.add
    local.tee 18
    i64.load
    local.set 23
    local.get 2
    i32.const 8
    i32.add
    local.tee 19
    i64.load
    local.set 35
    i64.const -4942790177534073029
    local.set 33
    loop ;; label = @1
      local.get 26
      local.get 32
      local.get 20
      local.get 26
      local.get 27
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1088
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 20
      i64.xor
      i32.const 32
      call 29
      local.tee 26
      i64.add
      local.tee 27
      i64.xor
      i32.const 24
      call 29
      local.tee 32
      local.get 27
      local.get 26
      local.get 20
      local.get 32
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1092
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 27
      i64.xor
      i32.const 16
      call 29
      local.tee 32
      i64.add
      local.tee 36
      i64.xor
      i32.const 63
      call 29
      local.set 26
      local.get 23
      local.get 33
      local.get 24
      local.get 23
      local.get 35
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1096
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 20
      i64.xor
      i32.const 32
      call 29
      local.tee 24
      i64.add
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 35
      local.get 23
      local.get 24
      local.get 20
      local.get 35
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1100
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 24
      i64.xor
      i32.const 16
      call 29
      local.tee 33
      i64.add
      local.tee 37
      i64.xor
      i32.const 63
      call 29
      local.set 20
      local.get 22
      local.get 34
      local.get 21
      local.get 22
      local.get 29
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1104
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 21
      i64.xor
      i32.const 32
      call 29
      local.tee 22
      i64.add
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 29
      local.get 23
      local.get 22
      local.get 21
      local.get 29
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1108
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 29
      i64.xor
      i32.const 16
      call 29
      local.tee 38
      i64.add
      local.tee 22
      i64.xor
      i32.const 63
      call 29
      local.set 21
      local.get 25
      local.get 31
      local.get 28
      local.get 25
      local.get 30
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1112
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 28
      i64.xor
      i32.const 32
      call 29
      local.tee 25
      i64.add
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 34
      local.get 23
      local.get 25
      local.get 28
      local.get 34
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1116
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 30
      i64.xor
      i32.const 16
      call 29
      local.tee 28
      i64.add
      local.tee 31
      i64.xor
      i32.const 63
      call 29
      local.set 25
      local.get 20
      local.get 22
      local.get 28
      local.get 20
      local.get 27
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1120
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 28
      i64.xor
      i32.const 32
      call 29
      local.tee 20
      i64.add
      local.tee 22
      i64.xor
      i32.const 24
      call 29
      local.tee 23
      local.get 22
      local.get 20
      local.get 28
      local.get 23
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1124
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 20
      i64.xor
      i32.const 16
      call 29
      local.tee 28
      i64.add
      local.tee 34
      i64.xor
      i32.const 63
      call 29
      local.set 23
      local.get 21
      local.get 31
      local.get 32
      local.get 21
      local.get 24
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1128
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 21
      i64.xor
      i32.const 32
      call 29
      local.tee 24
      i64.add
      local.tee 22
      i64.xor
      i32.const 24
      call 29
      local.tee 31
      local.get 22
      local.get 24
      local.get 21
      local.get 31
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1132
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 35
      i64.xor
      i32.const 16
      call 29
      local.tee 24
      i64.add
      local.tee 31
      i64.xor
      i32.const 63
      call 29
      local.set 22
      local.get 25
      local.get 36
      local.get 33
      local.get 25
      local.get 29
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1136
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 21
      i64.xor
      i32.const 32
      call 29
      local.tee 25
      i64.add
      local.tee 29
      i64.xor
      i32.const 24
      call 29
      local.tee 27
      local.get 29
      local.get 25
      local.get 21
      local.get 27
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1140
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 29
      i64.xor
      i32.const 16
      call 29
      local.tee 33
      i64.add
      local.tee 32
      i64.xor
      i32.const 63
      call 29
      local.set 25
      local.get 26
      local.get 37
      local.get 38
      local.get 26
      local.get 30
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1144
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 21
      i64.xor
      i32.const 32
      call 29
      local.tee 26
      i64.add
      local.tee 30
      i64.xor
      i32.const 24
      call 29
      local.tee 27
      local.get 30
      local.get 26
      local.get 21
      local.get 27
      i64.add
      local.get 3
      local.get 1
      i32.const 6
      i32.shl
      i32.const 1148
      i32.add
      i32.load
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.add
      local.tee 30
      i64.xor
      i32.const 16
      call 29
      local.tee 21
      i64.add
      local.tee 36
      i64.xor
      i32.const 63
      call 29
      local.set 26
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      i32.const 12
      i32.ne
      if ;; label = @2
        local.get 20
        local.set 27
        local.get 24
        local.set 20
        local.get 33
        local.set 24
        local.get 36
        local.set 33
        br 1 (;@1;)
      end
    end
    local.get 2
    local.get 20
    i64.store
    local.get 17
    local.get 26
    i64.store
    local.get 9
    local.get 24
    i64.store
    local.get 4
    local.get 32
    i64.store
    local.get 19
    local.get 35
    i64.store
    local.get 18
    local.get 23
    i64.store
    local.get 10
    local.get 33
    i64.store
    local.get 6
    local.get 36
    i64.store
    local.get 14
    local.get 29
    i64.store
    local.get 13
    local.get 22
    i64.store
    local.get 11
    local.get 21
    i64.store
    local.get 7
    local.get 34
    i64.store
    local.get 16
    local.get 30
    i64.store
    local.get 15
    local.get 25
    i64.store
    local.get 12
    local.get 28
    i64.store
    local.get 8
    local.get 31
    i64.store
    local.get 0
    local.get 20
    local.get 0
    i64.load
    i64.xor
    local.get 2
    i64.load offset=64
    i64.xor
    i64.store
    i32.const 1
    local.set 1
    loop ;; label = @1
      local.get 0
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 4
      local.get 2
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      i64.load
      local.get 4
      i64.load
      i64.xor
      local.get 2
      local.get 1
      i32.const 8
      i32.add
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.xor
      i64.store
      local.get 1
      i32.const 1
      i32.add
      local.tee 1
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 5
    global.set 6
  )
  (func (;23;) (type 2) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 6
    local.set 4
    global.get 6
    i32.const 64
    i32.add
    global.set 6
    local.get 4
    local.tee 3
    i64.const 0
    i64.store align=1
    local.get 3
    i64.const 0
    i64.store offset=8 align=1
    local.get 3
    i64.const 0
    i64.store offset=16 align=1
    local.get 3
    i64.const 0
    i64.store offset=24 align=1
    local.get 3
    i64.const 0
    i64.store offset=32 align=1
    local.get 3
    i64.const 0
    i64.store offset=40 align=1
    local.get 3
    i64.const 0
    i64.store offset=48 align=1
    local.get 3
    i64.const 0
    i64.store offset=56 align=1
    local.get 0
    i32.eqz
    local.get 1
    i32.eqz
    i32.or
    if (result i32) ;; label = @1
      i32.const -1
    else
      local.get 0
      i32.const 228
      i32.add
      local.tee 5
      i32.load
      local.get 2
      i32.gt_u
      if (result i32) ;; label = @2
        i32.const -1
      else
        local.get 0
        i64.load offset=80
        i64.const 0
        i64.eq
        if (result i32) ;; label = @3
          local.get 0
          local.get 0
          i32.const 224
          i32.add
          local.tee 2
          i32.load
          i64.extend_i32_u
          call 21
          local.get 0
          call 24
          local.get 0
          i32.const 96
          i32.add
          local.get 2
          i32.load
          local.tee 2
          i32.add
          i32.const 0
          i32.const 128
          local.get 2
          i32.sub
          call 65
          drop
          local.get 0
          local.get 0
          i32.const 96
          i32.add
          local.tee 6
          call 22
          i32.const 0
          local.set 2
          loop ;; label = @4
            local.get 3
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.get 0
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            i64.load
            call 25
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            i32.const 8
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 1
          local.get 3
          local.get 5
          i32.load
          call 66
          drop
          local.get 3
          i32.const 64
          call 20
          local.get 6
          i32.const 128
          call 20
          local.get 0
          i32.const 64
          call 20
          i32.const 0
        else
          i32.const -1
        end
      end
    end
    local.set 0
    local.get 4
    global.set 6
    local.get 0
  )
  (func (;24;) (type 3) (param i32)
    local.get 0
    i32.load8_s offset=232
    if ;; label = @1
      local.get 0
      i64.const -1
      i64.store offset=88
    end
    local.get 0
    i64.const -1
    i64.store offset=80
  )
  (func (;25;) (type 8) (param i32 i64)
    local.get 0
    local.get 1
    i64.store align=1
  )
  (func (;26;) (type 9) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 6
    local.set 7
    global.get 6
    i32.const 240
    i32.add
    global.set 6
    local.get 7
    local.set 6
    block (result i32) ;; label = @1
      local.get 2
      i32.eqz
      local.get 3
      i32.const 0
      i32.ne
      i32.and
      if (result i32) ;; label = @2
        i32.const -1
      else
        local.get 0
        i32.eqz
        local.get 1
        i32.const -1
        i32.add
        i32.const 63
        i32.gt_u
        i32.or
        if (result i32) ;; label = @3
          i32.const -1
        else
          local.get 5
          i32.const 64
          i32.gt_u
          local.get 4
          i32.eqz
          local.get 5
          i32.const 0
          i32.ne
          local.tee 8
          i32.and
          i32.or
          if (result i32) ;; label = @4
            i32.const -1
          else
            local.get 8
            if (result i32) ;; label = @5
              i32.const -1
              local.get 6
              local.get 1
              local.get 4
              local.get 5
              call 18
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
            else
              i32.const -1
              local.get 6
              local.get 1
              call 16
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
            end
            drop
            local.get 6
            local.get 2
            local.get 3
            call 19
            i32.const 0
            i32.lt_s
            if (result i32) ;; label = @5
              i32.const -1
            else
              local.get 6
              local.get 0
              local.get 1
              call 23
            end
          end
        end
      end
    end
    local.set 0
    local.get 6
    i32.const 240
    call 20
    local.get 7
    global.set 6
    local.get 0
  )
  (func (;27;) (type 7) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 6
    local.set 8
    global.get 6
    i32.const 384
    i32.add
    global.set 6
    local.get 8
    local.set 6
    local.get 8
    i32.const 312
    i32.add
    local.set 4
    local.get 8
    i32.const 248
    i32.add
    local.set 5
    local.get 8
    i32.const 240
    i32.add
    local.tee 9
    i32.const 0
    i32.store
    local.get 9
    local.get 1
    call 28
    local.get 1
    i32.const 65
    i32.lt_u
    if (result i32) ;; label = @1
      local.get 6
      local.get 1
      call 16
      local.tee 7
      i32.const 0
      i32.lt_s
      if (result i32) ;; label = @2
        local.get 7
      else
        local.get 6
        local.get 9
        i32.const 4
        call 19
        local.tee 7
        i32.const 0
        i32.lt_s
        if (result i32) ;; label = @3
          local.get 7
        else
          local.get 6
          local.get 2
          local.get 3
          call 19
          local.tee 2
          i32.const 0
          i32.lt_s
          if (result i32) ;; label = @4
            local.get 2
          else
            local.get 6
            local.get 0
            local.get 1
            call 23
          end
        end
      end
    else
      block (result i32) ;; label = @2
        local.get 6
        i32.const 64
        call 16
        local.tee 7
        i32.const 0
        i32.lt_s
        if (result i32) ;; label = @3
          local.get 7
        else
          local.get 6
          local.get 9
          i32.const 4
          call 19
          local.tee 7
          i32.const 0
          i32.lt_s
          if (result i32) ;; label = @4
            local.get 7
          else
            local.get 6
            local.get 2
            local.get 3
            call 19
            local.tee 2
            i32.const 0
            i32.lt_s
            if (result i32) ;; label = @5
              local.get 2
            else
              local.get 6
              local.get 4
              i32.const 64
              call 23
              local.tee 2
              i32.const 0
              i32.lt_s
              if (result i32) ;; label = @6
                local.get 2
              else
                local.get 0
                local.get 4
                i64.load align=1
                i64.store align=1
                local.get 0
                local.get 4
                i64.load offset=8 align=1
                i64.store offset=8 align=1
                local.get 0
                local.get 4
                i64.load offset=16 align=1
                i64.store offset=16 align=1
                local.get 0
                local.get 4
                i64.load offset=24 align=1
                i64.store offset=24 align=1
                local.get 0
                i32.const 32
                i32.add
                local.set 0
                local.get 5
                local.get 4
                i64.load align=1
                i64.store align=1
                local.get 5
                local.get 4
                i64.load offset=8 align=1
                i64.store offset=8 align=1
                local.get 5
                local.get 4
                i64.load offset=16 align=1
                i64.store offset=16 align=1
                local.get 5
                local.get 4
                i64.load offset=24 align=1
                i64.store offset=24 align=1
                local.get 5
                local.get 4
                i64.load offset=32 align=1
                i64.store offset=32 align=1
                local.get 5
                local.get 4
                i64.load offset=40 align=1
                i64.store offset=40 align=1
                local.get 5
                local.get 4
                i64.load offset=48 align=1
                i64.store offset=48 align=1
                local.get 5
                local.get 4
                i64.load offset=56 align=1
                i64.store offset=56 align=1
                local.get 1
                i32.const -32
                i32.add
                local.tee 1
                i32.const 64
                i32.gt_u
                if ;; label = @7
                  loop ;; label = @8
                    local.get 4
                    i32.const 64
                    local.get 5
                    i32.const 64
                    i32.const 0
                    i32.const 0
                    call 26
                    local.tee 2
                    i32.const 0
                    i32.lt_s
                    if ;; label = @9
                      local.get 2
                      br 7 (;@2;)
                    end
                    local.get 0
                    local.get 4
                    i64.load align=1
                    i64.store align=1
                    local.get 0
                    local.get 4
                    i64.load offset=8 align=1
                    i64.store offset=8 align=1
                    local.get 0
                    local.get 4
                    i64.load offset=16 align=1
                    i64.store offset=16 align=1
                    local.get 0
                    local.get 4
                    i64.load offset=24 align=1
                    i64.store offset=24 align=1
                    local.get 0
                    i32.const 32
                    i32.add
                    local.set 0
                    local.get 5
                    local.get 4
                    i64.load align=1
                    i64.store align=1
                    local.get 5
                    local.get 4
                    i64.load offset=8 align=1
                    i64.store offset=8 align=1
                    local.get 5
                    local.get 4
                    i64.load offset=16 align=1
                    i64.store offset=16 align=1
                    local.get 5
                    local.get 4
                    i64.load offset=24 align=1
                    i64.store offset=24 align=1
                    local.get 5
                    local.get 4
                    i64.load offset=32 align=1
                    i64.store offset=32 align=1
                    local.get 5
                    local.get 4
                    i64.load offset=40 align=1
                    i64.store offset=40 align=1
                    local.get 5
                    local.get 4
                    i64.load offset=48 align=1
                    i64.store offset=48 align=1
                    local.get 5
                    local.get 4
                    i64.load offset=56 align=1
                    i64.store offset=56 align=1
                    local.get 1
                    i32.const -32
                    i32.add
                    local.tee 1
                    i32.const 64
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                local.get 1
                local.get 5
                i32.const 64
                i32.const 0
                i32.const 0
                call 26
                local.tee 2
                i32.const 0
                i32.lt_s
                if (result i32) ;; label = @7
                  local.get 2
                else
                  local.get 0
                  local.get 4
                  local.get 1
                  call 66
                  drop
                  local.get 2
                end
              end
            end
          end
        end
      end
    end
    local.set 0
    local.get 6
    i32.const 240
    call 20
    local.get 8
    global.set 6
    local.get 0
  )
  (func (;28;) (type 5) (param i32 i32)
    local.get 0
    local.get 1
    i32.store align=1
  )
  (func (;29;) (type 10) (param i64 i32) (result i64)
    local.get 0
    i32.const 64
    local.get 1
    i32.sub
    i64.extend_i32_u
    i64.shl
    local.get 0
    local.get 1
    i64.extend_i32_u
    i64.shr_u
    i64.or
  )
  (func (;30;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 6
    local.set 5
    global.get 6
    i32.const 48
    i32.add
    global.set 6
    local.get 5
    local.set 2
    local.get 0
    call 43
    local.tee 3
    if (result i32) ;; label = @1
      local.get 3
    else
      local.get 1
      i32.const 1
      i32.gt_u
      if (result i32) ;; label = @2
        i32.const -26
      else
        local.get 0
        i32.load offset=48
        local.tee 6
        i32.const 3
        i32.shl
        local.tee 3
        local.get 0
        i32.load offset=44
        local.tee 4
        local.get 4
        local.get 3
        i32.lt_u
        select
        local.get 6
        i32.const 2
        i32.shl
        local.tee 4
        i32.div_u
        local.set 3
        local.get 2
        local.get 0
        i32.load offset=56
        i32.store offset=4
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        local.get 0
        i32.load offset=40
        i32.store offset=8
        local.get 2
        local.get 3
        local.get 4
        i32.mul
        i32.store offset=12
        local.get 2
        local.get 3
        i32.store offset=16
        local.get 2
        local.get 3
        i32.const 2
        i32.shl
        i32.store offset=20
        local.get 2
        local.get 6
        i32.store offset=24
        local.get 2
        local.get 0
        i32.load offset=52
        i32.store offset=28
        local.get 2
        local.get 1
        i32.store offset=32
        local.get 2
        local.get 0
        call 47
        local.tee 1
        if (result i32) ;; label = @3
          local.get 1
        else
          local.get 2
          call 42
          local.tee 1
          if (result i32) ;; label = @4
            local.get 1
          else
            local.get 0
            local.get 2
            call 39
            i32.const 0
          end
        end
      end
    end
    local.set 0
    local.get 5
    global.set 6
    local.get 0
  )
  (func (;31;) (type 11) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 6
    local.set 15
    global.get 6
    i32.const 80
    i32.add
    global.set 6
    local.get 15
    local.set 13
    block ;; label = @1
      local.get 8
      i32.const 4
      i32.lt_u
      if (result i32) ;; label = @2
        i32.const -2
      else
        local.get 8
        call 58
        local.tee 14
        if (result i32) ;; label = @3
          local.get 13
          local.get 14
          i32.store
          local.get 13
          local.get 8
          i32.store offset=4
          local.get 13
          local.get 3
          i32.store offset=8
          local.get 13
          local.get 4
          i32.store offset=12
          local.get 13
          local.get 5
          i32.store offset=16
          local.get 13
          local.get 6
          i32.store offset=20
          local.get 13
          i32.const 24
          i32.add
          local.tee 3
          i64.const 0
          i64.store align=4
          local.get 3
          i64.const 0
          i64.store offset=8 align=4
          local.get 13
          local.get 0
          i32.store offset=40
          local.get 13
          local.get 1
          i32.store offset=44
          local.get 13
          local.get 2
          i32.store offset=48
          local.get 13
          local.get 2
          i32.store offset=52
          local.get 13
          i32.const 0
          i32.store offset=60
          local.get 13
          i32.const 0
          i32.store offset=64
          local.get 13
          i32.const 4
          i32.store offset=68
          local.get 13
          local.get 12
          i32.store offset=56
          local.get 13
          local.get 11
          call 30
          local.tee 0
          if ;; label = @4
            local.get 14
            local.get 8
            call 37
            local.get 14
            call 59
            br 3 (;@1;)
          end
          local.get 7
          if ;; label = @4
            local.get 7
            local.get 14
            local.get 8
            call 66
            drop
          end
          local.get 9
          i32.const 0
          i32.ne
          local.get 10
          i32.const 0
          i32.ne
          i32.and
          if ;; label = @4
            local.get 9
            local.get 10
            local.get 13
            local.get 11
            call 49
            if ;; label = @5
              local.get 14
              local.get 8
              call 37
              local.get 9
              local.get 10
              call 37
              local.get 14
              call 59
              i32.const -31
              local.set 0
              br 4 (;@1;)
            end
          end
          local.get 14
          local.get 8
          call 37
          local.get 14
          call 59
          i32.const 0
        else
          i32.const -22
        end
      end
      local.set 0
    end
    local.get 15
    global.set 6
    local.get 0
  )
  (func (;32;) (type 4) (param i32) (result i32)
    block (result i32) ;; label = @1
      block ;; label = @2
        block ;; label = @3
          block ;; label = @4
            block ;; label = @5
              block ;; label = @6
                block ;; label = @7
                  block ;; label = @8
                    block ;; label = @9
                      block ;; label = @10
                        block ;; label = @11
                          block ;; label = @12
                            block ;; label = @13
                              block ;; label = @14
                                block ;; label = @15
                                  block ;; label = @16
                                    block ;; label = @17
                                      block ;; label = @18
                                        block ;; label = @19
                                          block ;; label = @20
                                            block ;; label = @21
                                              block ;; label = @22
                                                block ;; label = @23
                                                  block ;; label = @24
                                                    block ;; label = @25
                                                      block ;; label = @26
                                                        block ;; label = @27
                                                          block ;; label = @28
                                                            block ;; label = @29
                                                              block ;; label = @30
                                                                block ;; label = @31
                                                                  block ;; label = @32
                                                                    block ;; label = @33
                                                                      block ;; label = @34
                                                                        block ;; label = @35
                                                                          block ;; label = @36
                                                                            block ;; label = @37
                                                                              block ;; label = @38
                                                                                local.get 0
                                                                                i32.const -35
                                                                                i32.sub
                                                                                br_table 35 (;@3;) 34 (;@4;) 33 (;@5;) 32 (;@6;) 31 (;@7;) 30 (;@8;) 29 (;@9;) 28 (;@10;) 27 (;@11;) 26 (;@12;) 25 (;@13;) 24 (;@14;) 23 (;@15;) 22 (;@16;) 21 (;@17;) 20 (;@18;) 19 (;@19;) 18 (;@20;) 17 (;@21;) 16 (;@22;) 15 (;@23;) 14 (;@24;) 13 (;@25;) 12 (;@26;) 11 (;@27;) 10 (;@28;) 9 (;@29;) 8 (;@30;) 7 (;@31;) 6 (;@32;) 5 (;@33;) 4 (;@34;) 3 (;@35;) 2 (;@36;) 1 (;@37;) 0 (;@38;) 36 (;@2;)
                                                                              end
                                                                              i32.const 3076
                                                                              br 36 (;@1;)
                                                                            end
                                                                            i32.const 3053
                                                                            br 35 (;@1;)
                                                                          end
                                                                          i32.const 3033
                                                                          br 34 (;@1;)
                                                                        end
                                                                        i32.const 3014
                                                                        br 33 (;@1;)
                                                                      end
                                                                      i32.const 2992
                                                                      br 32 (;@1;)
                                                                    end
                                                                    i32.const 2971
                                                                    br 31 (;@1;)
                                                                  end
                                                                  i32.const 2953
                                                                  br 30 (;@1;)
                                                                end
                                                                i32.const 2936
                                                                br 29 (;@1;)
                                                              end
                                                              i32.const 2907
                                                              br 28 (;@1;)
                                                            end
                                                            i32.const 2879
                                                            br 27 (;@1;)
                                                          end
                                                          i32.const 2859
                                                          br 26 (;@1;)
                                                        end
                                                        i32.const 2840
                                                        br 25 (;@1;)
                                                      end
                                                      i32.const 2817
                                                      br 24 (;@1;)
                                                    end
                                                    i32.const 2794
                                                    br 23 (;@1;)
                                                  end
                                                  i32.const 2769
                                                  br 22 (;@1;)
                                                end
                                                i32.const 2744
                                                br 21 (;@1;)
                                              end
                                              i32.const 2730
                                              br 20 (;@1;)
                                            end
                                            i32.const 2715
                                            br 19 (;@1;)
                                          end
                                          i32.const 2660
                                          br 18 (;@1;)
                                        end
                                        i32.const 2613
                                        br 17 (;@1;)
                                      end
                                      i32.const 2562
                                      br 16 (;@1;)
                                    end
                                    i32.const 2506
                                    br 15 (;@1;)
                                  end
                                  i32.const 2482
                                  br 14 (;@1;)
                                end
                                i32.const 2449
                                br 13 (;@1;)
                              end
                              i32.const 2412
                              br 12 (;@1;)
                            end
                            i32.const 2381
                            br 11 (;@1;)
                          end
                          i32.const 2346
                          br 10 (;@1;)
                        end
                        i32.const 2322
                        br 9 (;@1;)
                      end
                      i32.const 2303
                      br 8 (;@1;)
                    end
                    i32.const 2286
                    br 7 (;@1;)
                  end
                  i32.const 2268
                  br 6 (;@1;)
                end
                i32.const 2252
                br 5 (;@1;)
              end
              i32.const 2236
              br 4 (;@1;)
            end
            i32.const 2218
            br 3 (;@1;)
          end
          i32.const 2165
          br 2 (;@1;)
        end
        i32.const 2119
        br 1 (;@1;)
      end
      i32.const 2100
    end
  )
  (func (;33;) (type 5) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 1024
    call 65
    drop
  )
  (func (;34;) (type 5) (param i32 i32)
    local.get 0
    local.get 1
    i32.const 1024
    call 66
    drop
  )
  (func (;35;) (type 5) (param i32 i32)
    (local i32 i32)
    i32.const 0
    local.set 2
    loop ;; label = @1
      local.get 0
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.tee 3
      local.get 3
      i64.load
      local.get 1
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      i64.load
      i64.xor
      i64.store
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 128
      i32.ne
      br_if 0 (;@1;)
    end
  )
  (func (;36;) (type 1) (param i32 i32) (result i32)
    (local i32)
    block (result i32) ;; label = @1
      local.get 0
      if (result i32) ;; label = @2
        local.get 1
        i32.const 10
        i32.shl
        local.set 2
        local.get 1
        if ;; label = @3
          i32.const -22
          local.get 2
          local.get 1
          i32.div_u
          i32.const 1024
          i32.ne
          br_if 2 (;@1;)
          drop
        end
        local.get 0
        local.get 2
        call 58
        local.tee 0
        i32.store
        i32.const 0
        i32.const -22
        local.get 0
        select
      else
        i32.const -22
      end
    end
    local.tee 0
  )
  (func (;37;) (type 5) (param i32 i32)
    (local i32 i32)
    global.get 6
    local.set 2
    global.get 6
    i32.const 16
    i32.add
    global.set 6
    local.get 2
    i32.const 4
    i32.add
    local.tee 3
    local.get 0
    i32.store
    local.get 2
    local.tee 0
    local.get 1
    i32.store
    local.get 3
    i32.load
    i32.const 0
    local.get 0
    i32.load
    call 65
    drop
    local.get 2
    global.set 6
  )
  (func (;38;) (type 5) (param i32 i32)
    (local i32)
    local.get 1
    i32.const 0
    i32.ne
    local.get 0
    i32.load
    local.tee 2
    i32.const 0
    i32.ne
    i32.and
    if ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=12
      i32.const 10
      i32.shl
      call 37
    end
  )
  (func (;39;) (type 5) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 6
    local.set 3
    global.get 6
    i32.const 2048
    i32.add
    global.set 6
    local.get 3
    local.set 2
    local.get 3
    i32.const 1024
    i32.add
    local.set 4
    local.get 0
    i32.const 0
    i32.ne
    local.get 1
    i32.const 0
    i32.ne
    i32.and
    if ;; label = @1
      local.get 2
      local.get 1
      i32.load
      local.get 1
      i32.const 20
      i32.add
      local.tee 6
      i32.load
      i32.const 10
      i32.shl
      i32.add
      i32.const -1024
      i32.add
      call 34
      local.get 1
      i32.const 24
      i32.add
      local.tee 7
      i32.load
      i32.const 1
      i32.gt_u
      if ;; label = @2
        i32.const 1
        local.set 5
        loop ;; label = @3
          local.get 2
          local.get 1
          i32.load
          local.get 6
          i32.load
          local.tee 8
          i32.const -1
          i32.add
          local.get 8
          local.get 5
          i32.mul
          i32.add
          i32.const 10
          i32.shl
          i32.add
          call 35
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 7
          i32.load
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 2
      call 40
      local.get 0
      i32.load
      local.get 0
      i32.load offset=4
      local.get 4
      i32.const 1024
      call 27
      drop
      local.get 2
      i32.const 1024
      call 37
      local.get 4
      i32.const 1024
      call 37
      local.get 1
      local.get 0
      i32.load offset=68
      i32.const 1
      i32.and
      call 38
      local.get 1
      i32.load
      local.tee 0
      call 59
    end
    local.get 3
    global.set 6
  )
  (func (;40;) (type 5) (param i32 i32)
    (local i32)
    i32.const 0
    local.set 2
    loop ;; label = @1
      local.get 0
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.get 1
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      i64.load
      call 25
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 128
      i32.ne
      br_if 0 (;@1;)
    end
  )
  (func (;41;) (type 7) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 1
    i32.load offset=12
    local.set 5
    block (result i32) ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      local.tee 6
      if ;; label = @2
        local.get 5
        i32.const -1
        i32.add
        local.get 1
        i32.load8_s offset=8
        local.tee 4
        i32.eqz
        br_if 1 (;@1;)
        drop
        local.get 0
        i32.load offset=16
        local.get 4
        i32.const 255
        i32.and
        i32.mul
        local.set 4
      else
        local.get 0
        i32.load offset=20
        local.get 0
        i32.load offset=16
        i32.sub
        local.set 4
      end
      local.get 5
      i32.const -1
      i32.add
      local.get 4
      i32.add
      local.get 4
      local.get 5
      i32.eqz
      i32.const 31
      i32.shl
      i32.const 31
      i32.shr_s
      i32.add
      local.get 3
      select
    end
    local.tee 3
    i32.const -1
    i32.add
    i64.extend_i32_u
    local.get 3
    i64.extend_i32_u
    local.get 2
    i64.extend_i32_u
    local.tee 7
    local.get 7
    i64.mul
    i64.const 32
    i64.shr_u
    i64.mul
    i64.const 32
    i64.shr_u
    i64.sub
    local.get 6
    if (result i64) ;; label = @1
      i64.const 0
    else
      local.get 1
      i32.load8_s offset=8
      local.tee 1
      i32.const 3
      i32.eq
      if (result i64) ;; label = @2
        i64.const 0
      else
        local.get 0
        i32.load offset=16
        local.get 1
        i32.const 255
        i32.and
        i32.const 1
        i32.add
        i32.mul
        i64.extend_i32_u
      end
    end
    i64.add
    local.get 0
    i32.load offset=20
    i64.extend_i32_u
    i64.rem_u
    i32.wrap_i64
  )
  (func (;42;) (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 6
    local.set 5
    global.get 6
    i32.const 32
    i32.add
    global.set 6
    local.get 5
    i32.const 16
    i32.add
    local.set 6
    local.get 5
    local.set 3
    block (result i32) ;; label = @1
      local.get 0
      if (result i32) ;; label = @2
        local.get 0
        i32.const 24
        i32.add
        local.tee 9
        i32.load
        local.tee 1
        if (result i32) ;; label = @3
          local.get 1
          i32.const 4
          call 60
          local.tee 4
          if (result i32) ;; label = @4
            block ;; label = @5
              local.get 0
              i32.const 8
              i32.add
              local.tee 11
              i32.load
              if ;; label = @6
                local.get 0
                i32.const 28
                i32.add
                local.set 10
                local.get 3
                i32.const 4
                i32.add
                local.set 12
                local.get 3
                i32.const 8
                i32.add
                local.set 13
                local.get 3
                i32.const 12
                i32.add
                local.set 14
                i32.const 0
                local.set 7
                loop ;; label = @7
                  block ;; label = @8
                    i32.const 0
                    local.set 8
                    loop ;; label = @9
                      local.get 1
                      if ;; label = @10
                        local.get 8
                        i32.const 255
                        i32.and
                        local.set 15
                        i32.const 0
                        local.set 1
                        loop ;; label = @11
                          local.get 1
                          local.get 10
                          i32.load
                          local.tee 2
                          i32.ge_u
                          if ;; label = @12
                            local.get 4
                            local.get 1
                            local.get 2
                            i32.sub
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            call 57
                            br_if 4 (;@8;)
                          end
                          local.get 3
                          local.get 7
                          i32.store
                          local.get 12
                          local.get 1
                          i32.store
                          local.get 13
                          local.get 15
                          i32.store8
                          local.get 14
                          i32.const 0
                          i32.store
                          local.get 6
                          local.get 3
                          i64.load align=4
                          i64.store align=4
                          local.get 6
                          local.get 3
                          i64.load offset=8 align=4
                          i64.store offset=8 align=4
                          local.get 0
                          local.get 6
                          call 56
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 9
                          i32.load
                          local.tee 2
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 2
                          local.set 1
                        end
                      else
                        i32.const 0
                        local.set 1
                      end
                      local.get 1
                      local.get 10
                      i32.load
                      i32.sub
                      local.tee 2
                      local.get 1
                      i32.lt_u
                      if ;; label = @10
                        local.get 2
                        local.set 1
                        loop ;; label = @11
                          i32.const -33
                          local.get 4
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          call 57
                          br_if 10 (;@1;)
                          drop
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 9
                          i32.load
                          local.tee 2
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 2
                          local.set 1
                        end
                      end
                      local.get 8
                      i32.const 1
                      i32.add
                      local.tee 8
                      i32.const 4
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 11
                    i32.load
                    i32.lt_u
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                end
                local.get 4
                call 59
                i32.const -33
                br 5 (;@1;)
              end
            end
            local.get 4
            call 59
            i32.const 0
          else
            i32.const -22
          end
        else
          i32.const -33
        end
      else
        i32.const -33
      end
    end
    local.set 0
    local.get 5
    global.set 6
    local.get 0
  )
  (func (;43;) (type 4) (param i32) (result i32)
    (local i32)
    block (result i32) ;; label = @1
      local.get 0
      if (result i32) ;; label = @2
        local.get 0
        i32.load
        if (result i32) ;; label = @3
          local.get 0
          i32.load offset=4
          i32.const 4
          i32.lt_u
          if (result i32) ;; label = @4
            i32.const -2
          else
            local.get 0
            i32.load offset=8
            i32.eqz
            if ;; label = @5
              i32.const -18
              local.get 0
              i32.load offset=12
              br_if 4 (;@1;)
              drop
            end
            local.get 0
            i32.load offset=20
            local.set 1
            local.get 0
            i32.load offset=16
            if (result i32) ;; label = @5
              i32.const -6
              local.get 1
              i32.const 8
              i32.lt_u
              br_if 4 (;@1;)
            else
              i32.const -19
              local.get 1
              br_if 4 (;@1;)
            end
            drop
            local.get 0
            i32.load offset=24
            i32.eqz
            if ;; label = @5
              i32.const -20
              local.get 0
              i32.load offset=28
              br_if 4 (;@1;)
              drop
            end
            local.get 0
            i32.load offset=32
            i32.eqz
            if ;; label = @5
              i32.const -21
              local.get 0
              i32.load offset=36
              br_if 4 (;@1;)
              drop
            end
            local.get 0
            i32.load offset=44
            local.tee 1
            i32.const 8
            i32.lt_u
            if (result i32) ;; label = @5
              i32.const -14
            else
              local.get 1
              i32.const 2097152
              i32.gt_u
              if (result i32) ;; label = @6
                i32.const -15
              else
                local.get 1
                local.get 0
                i32.load offset=48
                local.tee 1
                i32.const 3
                i32.shl
                i32.lt_u
                if (result i32) ;; label = @7
                  i32.const -14
                else
                  local.get 0
                  i32.load offset=40
                  if (result i32) ;; label = @8
                    local.get 1
                    if (result i32) ;; label = @9
                      local.get 1
                      i32.const 16777215
                      i32.gt_u
                      if (result i32) ;; label = @10
                        i32.const -17
                      else
                        local.get 0
                        i32.load offset=52
                        local.tee 1
                        if (result i32) ;; label = @11
                          local.get 1
                          i32.const 16777215
                          i32.gt_u
                          if (result i32) ;; label = @12
                            i32.const -29
                          else
                            local.get 0
                            i32.load offset=64
                            i32.eqz
                            local.set 1
                            local.get 0
                            i32.load offset=60
                            if (result i32) ;; label = @13
                              i32.const -23
                              local.get 1
                              br_if 12 (;@1;)
                            else
                              i32.const -24
                              local.get 1
                              i32.eqz
                              br_if 12 (;@1;)
                            end
                            drop
                            i32.const 0
                          end
                        else
                          i32.const -28
                        end
                      end
                    else
                      i32.const -16
                    end
                  else
                    i32.const -12
                  end
                end
              end
            end
          end
        else
          i32.const -1
        end
      else
        i32.const -25
      end
    end
    local.tee 0
  )
  (func (;44;) (type 5) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 6
    local.set 4
    global.get 6
    i32.const 1024
    i32.add
    global.set 6
    local.get 4
    local.set 2
    local.get 1
    i32.const 24
    i32.add
    local.tee 7
    i32.load
    if ;; label = @1
      local.get 0
      i32.const 64
      i32.add
      local.set 5
      local.get 0
      i32.const 68
      i32.add
      local.set 8
      local.get 1
      i32.const 20
      i32.add
      local.set 6
      i32.const 0
      local.set 3
      loop ;; label = @2
        local.get 5
        i32.const 0
        call 28
        local.get 8
        local.get 3
        call 28
        local.get 2
        i32.const 1024
        local.get 0
        i32.const 72
        call 27
        drop
        local.get 1
        i32.load
        local.get 6
        i32.load
        local.get 3
        i32.mul
        i32.const 10
        i32.shl
        i32.add
        local.get 2
        call 45
        local.get 5
        i32.const 1
        call 28
        local.get 2
        i32.const 1024
        local.get 0
        i32.const 72
        call 27
        drop
        local.get 1
        i32.load
        local.get 6
        i32.load
        local.get 3
        i32.mul
        i32.const 1
        i32.add
        i32.const 10
        i32.shl
        i32.add
        local.get 2
        call 45
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 7
        i32.load
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 1024
    call 37
    local.get 4
    global.set 6
  )
  (func (;45;) (type 5) (param i32 i32)
    (local i32)
    i32.const 0
    local.set 2
    loop ;; label = @1
      local.get 0
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      local.get 1
      local.get 2
      i32.const 3
      i32.shl
      i32.add
      call 15
      i64.store
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 128
      i32.ne
      br_if 0 (;@1;)
    end
  )
  (func (;46;) (type 12) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 6
    local.set 6
    global.get 6
    i32.const 256
    i32.add
    global.set 6
    local.get 6
    local.set 4
    local.get 6
    i32.const 240
    i32.add
    local.set 3
    local.get 0
    i32.eqz
    local.get 1
    i32.eqz
    i32.or
    i32.eqz
    if ;; label = @1
      local.get 4
      i32.const 64
      call 16
      drop
      local.get 3
      local.get 1
      i32.load offset=48
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 3
      local.get 1
      i32.load offset=4
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 3
      local.get 1
      i32.load offset=44
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 3
      local.get 1
      i32.load offset=40
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 3
      local.get 1
      i32.load offset=56
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 3
      local.get 2
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 3
      local.get 1
      i32.const 12
      i32.add
      local.tee 2
      i32.load
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 1
      i32.const 8
      i32.add
      local.tee 5
      i32.load
      local.tee 7
      if ;; label = @2
        local.get 4
        local.get 7
        local.get 2
        i32.load
        call 19
        drop
        local.get 1
        i32.load offset=68
        i32.const 1
        i32.and
        if ;; label = @3
          local.get 5
          i32.load
          local.get 2
          i32.load
          call 37
          local.get 2
          i32.const 0
          i32.store
        end
      end
      local.get 3
      local.get 1
      i32.const 20
      i32.add
      local.tee 2
      i32.load
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 1
      i32.load offset=16
      local.tee 5
      if ;; label = @2
        local.get 4
        local.get 5
        local.get 2
        i32.load
        call 19
        drop
      end
      local.get 3
      local.get 1
      i32.const 28
      i32.add
      local.tee 2
      i32.load
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 1
      i32.const 24
      i32.add
      local.tee 5
      i32.load
      local.tee 7
      if ;; label = @2
        local.get 4
        local.get 7
        local.get 2
        i32.load
        call 19
        drop
        local.get 1
        i32.load offset=68
        i32.const 2
        i32.and
        if ;; label = @3
          local.get 5
          i32.load
          local.get 2
          i32.load
          call 37
          local.get 2
          i32.const 0
          i32.store
        end
      end
      local.get 3
      local.get 1
      i32.const 36
      i32.add
      local.tee 2
      i32.load
      call 28
      local.get 4
      local.get 3
      i32.const 4
      call 19
      drop
      local.get 1
      i32.load offset=32
      local.tee 1
      if ;; label = @2
        local.get 4
        local.get 1
        local.get 2
        i32.load
        call 19
        drop
      end
      local.get 4
      local.get 0
      i32.const 64
      call 23
      drop
    end
    local.get 6
    global.set 6
  )
  (func (;47;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 6
    local.set 4
    global.get 6
    i32.const 80
    i32.add
    global.set 6
    local.get 4
    local.set 2
    local.get 0
    i32.eqz
    local.get 1
    i32.eqz
    i32.or
    if ;; label = @1
      i32.const -25
      local.set 3
    else
      local.get 0
      local.get 0
      i32.load offset=12
      call 36
      local.tee 3
      i32.eqz
      if ;; label = @2
        local.get 2
        local.get 1
        local.get 0
        i32.load offset=32
        call 46
        local.get 2
        i32.const 64
        i32.add
        i32.const 8
        call 37
        local.get 2
        local.get 0
        call 44
        local.get 2
        i32.const 72
        call 37
        i32.const 0
        local.set 3
      end
    end
    local.get 4
    global.set 6
    local.get 3
  )
  (func (;48;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 0
    i32.lt_s
    if (result i32) ;; label = @1
      local.get 1
      i32.const 45
      i32.store8
      i32.const 0
      local.get 0
      i32.sub
      local.set 0
      local.get 1
      i32.const 1
      i32.add
    else
      local.get 1
    end
    local.set 2
    local.get 0
    local.set 3
    loop ;; label = @1
      local.get 2
      i32.const 1
      i32.add
      local.set 2
      local.get 3
      i32.const 10
      i32.div_s
      local.set 4
      local.get 3
      i32.const 9
      i32.add
      i32.const 18
      i32.gt_u
      if ;; label = @2
        local.get 4
        local.set 3
        br 1 (;@1;)
      end
    end
    local.get 2
    i32.const 0
    i32.store8
    loop ;; label = @1
      local.get 2
      i32.const -1
      i32.add
      local.tee 2
      local.get 0
      i32.const 10
      i32.rem_s
      i32.const 3086
      i32.add
      i32.load8_s
      i32.store8
      local.get 0
      i32.const 10
      i32.div_s
      local.set 3
      local.get 0
      i32.const 9
      i32.add
      i32.const 18
      i32.gt_u
      if ;; label = @2
        local.get 3
        local.set 0
        br 1 (;@1;)
      end
    end
    local.get 1
  )
  (func (;49;) (type 7) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 6
    local.set 6
    global.get 6
    i32.const 32
    i32.add
    global.set 6
    local.get 6
    local.set 4
    block ;; label = @1
      block ;; label = @2
        block ;; label = @3
          block ;; label = @4
            block ;; label = @5
              local.get 3
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 1
            i32.const 12
            i32.lt_u
            if ;; label = @5
              i32.const -31
              local.set 0
            else
              local.get 0
              i32.const 3097
              i64.load align=1
              i64.store align=1
              local.get 0
              i32.const 3105
              i32.load align=1
              i32.store offset=8 align=1
              br 3 (;@2;)
            end
            br 3 (;@1;)
          end
          local.get 1
          i32.const 12
          i32.lt_u
          if ;; label = @4
            i32.const -31
            local.set 0
          else
            local.get 0
            i32.const 3109
            i64.load align=1
            i64.store align=1
            local.get 0
            i32.const 3117
            i32.load align=1
            i32.store offset=8 align=1
            br 2 (;@2;)
          end
          br 2 (;@1;)
        end
        i32.const -31
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      call 43
      if ;; label = @2
        local.get 2
        call 43
        local.set 0
        br 1 (;@1;)
      end
      local.get 2
      i32.load offset=56
      local.get 4
      call 48
      drop
      local.get 1
      i32.const -11
      i32.add
      local.tee 5
      local.get 4
      call 62
      local.tee 1
      i32.le_u
      if ;; label = @2
        i32.const -31
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.const 11
      i32.add
      local.tee 3
      local.get 1
      i32.add
      local.set 0
      local.get 3
      local.get 4
      local.get 1
      i32.const 1
      i32.add
      call 66
      drop
      local.get 0
      i32.const 3
      i32.add
      local.set 3
      local.get 5
      local.get 1
      i32.sub
      local.tee 5
      i32.const -3
      i32.add
      local.set 1
      local.get 5
      i32.const 4
      i32.lt_u
      if ;; label = @2
        i32.const -31
        local.set 0
      else
        local.get 0
        i32.const 4025636
        i32.store align=1
        local.get 2
        i32.load offset=44
        local.get 4
        call 48
        drop
        local.get 1
        local.get 4
        call 62
        local.tee 0
        i32.le_u
        if ;; label = @3
          i32.const -31
          local.set 0
          br 2 (;@1;)
        end
        local.get 3
        local.get 4
        local.get 0
        i32.const 1
        i32.add
        call 66
        drop
        local.get 3
        local.get 0
        i32.add
        local.tee 5
        i32.const 3
        i32.add
        local.set 3
        local.get 1
        local.get 0
        i32.sub
        local.tee 0
        i32.const -3
        i32.add
        local.set 1
        local.get 0
        i32.const 4
        i32.lt_u
        if ;; label = @3
          i32.const -31
          local.set 0
        else
          local.get 5
          i32.const 4027436
          i32.store align=1
          local.get 2
          i32.load offset=40
          local.get 4
          call 48
          drop
          local.get 1
          local.get 4
          call 62
          local.tee 0
          i32.le_u
          if ;; label = @4
            i32.const -31
            local.set 0
            br 3 (;@1;)
          end
          local.get 3
          local.get 4
          local.get 0
          i32.const 1
          i32.add
          call 66
          drop
          local.get 3
          local.get 0
          i32.add
          local.tee 3
          i32.const 3
          i32.add
          local.set 5
          local.get 1
          local.get 0
          i32.sub
          local.tee 0
          i32.const -3
          i32.add
          local.set 1
          local.get 0
          i32.const 4
          i32.lt_u
          if ;; label = @4
            i32.const -31
            local.set 0
          else
            local.get 3
            i32.const 4026412
            i32.store align=1
            local.get 2
            i32.load offset=48
            local.get 4
            call 48
            drop
            local.get 1
            local.get 4
            call 62
            local.tee 3
            i32.le_u
            if ;; label = @5
              i32.const -31
              local.set 0
              br 4 (;@1;)
            end
            local.get 5
            local.get 3
            i32.add
            local.set 0
            local.get 1
            local.get 3
            i32.sub
            local.set 1
            local.get 5
            local.get 4
            local.get 3
            i32.const 1
            i32.add
            call 66
            drop
            local.get 2
            i32.const 36
            i32.add
            local.tee 3
            i32.load
            if ;; label = @5
              local.get 1
              i32.const 7
              i32.lt_u
              if ;; label = @6
                i32.const -31
                local.set 0
                br 5 (;@1;)
              end
              local.get 0
              i32.const 3079
              i32.load align=1
              i32.store align=1
              local.get 0
              i32.const 3083
              i32.load16_s align=1
              i32.store16 offset=4 align=1
              local.get 0
              i32.const 3085
              i32.load8_s
              i32.store8 offset=6
              local.get 0
              i32.const 6
              i32.add
              local.tee 0
              local.get 1
              i32.const -6
              i32.add
              local.tee 4
              local.get 2
              i32.load offset=32
              local.get 3
              i32.load
              call 50
              local.tee 1
              i32.const -1
              i32.eq
              local.set 3
              local.get 0
              local.get 1
              i32.add
              local.set 0
              local.get 4
              i32.const 0
              local.get 1
              local.get 3
              select
              i32.sub
              local.set 1
              local.get 3
              if ;; label = @6
                i32.const -31
                local.set 0
                br 5 (;@1;)
              end
            end
            local.get 2
            i32.const 20
            i32.add
            local.tee 5
            i32.load
            if ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const -1
              i32.add
              local.set 4
              local.get 1
              i32.const 2
              i32.lt_u
              if ;; label = @6
                i32.const -31
                local.set 0
              else
                local.get 0
                i32.const 36
                i32.store16 align=1
                local.get 3
                local.get 4
                local.get 2
                i32.load offset=16
                local.get 5
                i32.load
                call 50
                local.tee 1
                i32.const -1
                i32.eq
                local.set 0
                local.get 4
                i32.const 0
                local.get 1
                local.get 0
                select
                i32.sub
                local.set 4
                local.get 3
                local.get 3
                local.get 1
                i32.add
                local.get 0
                select
                local.set 1
                local.get 0
                if ;; label = @7
                  i32.const -31
                  local.set 0
                else
                  local.get 2
                  i32.const 4
                  i32.add
                  local.tee 0
                  i32.load
                  if ;; label = @8
                    local.get 4
                    i32.const 2
                    i32.lt_u
                    if ;; label = @9
                      i32.const -31
                      local.set 0
                    else
                      local.get 1
                      i32.const 36
                      i32.store16 align=1
                      i32.const 0
                      i32.const -31
                      local.get 1
                      i32.const 1
                      i32.add
                      local.get 4
                      i32.const -1
                      i32.add
                      local.get 2
                      i32.load
                      local.get 0
                      i32.load
                      call 50
                      i32.const -1
                      i32.ne
                      select
                      local.set 0
                      local.get 6
                      global.set 6
                      local.get 0
                      return
                    end
                  else
                    i32.const 0
                    local.set 0
                  end
                end
              end
            else
              i32.const 0
              local.set 0
            end
          end
        end
      end
    end
    local.get 6
    global.set 6
    local.get 0
  )
  (func (;50;) (type 7) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 3
    i32.const 3
    i32.div_u
    i32.const 2
    i32.shl
    local.set 4
    block ;; label = @1
      block ;; label = @2
        block ;; label = @3
          block ;; label = @4
            block ;; label = @5
              local.get 3
              i32.const 3
              i32.rem_u
              i32.const 3
              i32.and
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 4
            i32.const 1
            i32.or
            local.set 4
            br 2 (;@2;)
          end
          br 1 (;@2;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 2
      i32.add
      local.set 4
    end
    local.get 4
    local.get 1
    i32.lt_u
    if ;; label = @1
      local.get 3
      if ;; label = @2
        i32.const 0
        local.set 5
        i32.const 0
        local.set 1
        loop ;; label = @3
          local.get 2
          i32.load8_u
          local.get 5
          i32.const 8
          i32.shl
          i32.or
          local.set 6
          local.get 0
          local.set 5
          local.get 1
          i32.const 8
          i32.add
          local.set 7
          loop ;; label = @4
            local.get 5
            i32.const 1
            i32.add
            local.set 0
            local.get 5
            local.get 6
            local.get 7
            i32.const -6
            i32.add
            local.tee 1
            i32.shr_u
            i32.const 63
            i32.and
            call 51
            i32.store8
            local.get 1
            i32.const 5
            i32.gt_u
            if ;; label = @5
              local.get 0
              local.set 5
              local.get 1
              local.set 7
              br 1 (;@4;)
            end
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 3
          i32.const -1
          i32.add
          local.tee 3
          if ;; label = @4
            local.get 6
            local.set 5
            br 1 (;@3;)
          end
        end
        local.get 1
        if ;; label = @3
          local.get 0
          local.get 6
          i32.const 12
          local.get 7
          i32.sub
          i32.shl
          i32.const 63
          i32.and
          call 51
          i32.store8
          local.get 5
          i32.const 2
          i32.add
          local.set 0
        end
      end
      local.get 0
      i32.const 0
      i32.store8
    else
      i32.const -1
      local.set 4
    end
    local.get 4
  )
  (func (;51;) (type 4) (param i32) (result i32)
    (local i32 i32)
    i32.const 0
    local.get 0
    i32.const 62
    i32.xor
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 43
    i32.and
    i32.const 43
    i32.xor
    local.get 0
    i32.const 65510
    i32.add
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 1
    local.get 0
    i32.const 65
    i32.add
    i32.and
    i32.or
    i32.const 0
    local.get 0
    i32.const 63
    i32.xor
    i32.sub
    i32.const 8
    i32.shr_u
    i32.const 47
    i32.and
    i32.const 47
    i32.xor
    i32.or
    local.get 0
    i32.const 65484
    i32.add
    i32.const 8
    i32.shr_u
    local.tee 2
    local.get 0
    i32.const 71
    i32.add
    i32.and
    local.get 1
    i32.const 255
    i32.xor
    i32.and
    i32.or
    local.get 0
    i32.const 65474
    i32.add
    i32.const 8
    i32.shr_u
    local.get 0
    i32.const 252
    i32.add
    i32.and
    local.get 2
    i32.const 255
    i32.and
    i32.const 255
    i32.xor
    i32.and
    i32.or
  )
  (func (;52;) (type 12) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 6
    local.set 12
    global.get 6
    i32.const 2048
    i32.add
    global.set 6
    local.get 12
    i32.const 1024
    i32.add
    local.tee 3
    local.get 1
    call 34
    local.get 3
    local.get 0
    call 35
    local.get 12
    local.tee 1
    local.get 3
    call 34
    i32.const 0
    local.set 0
    loop ;; label = @1
      local.get 3
      local.get 0
      i32.const 4
      i32.shl
      local.tee 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i64.load
      local.get 3
      local.get 4
      i32.const 4
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 12
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 5
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 8
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 7
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 3
      local.get 4
      i32.const 1
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 13
      i64.load
      local.get 3
      local.get 4
      i32.const 5
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 14
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 13
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 9
      local.get 23
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 9
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 23
      call 53
      local.tee 26
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 10
      local.get 21
      local.get 22
      call 53
      local.tee 21
      i64.store
      local.get 23
      local.get 21
      i64.xor
      i32.const 63
      call 29
      local.set 21
      local.get 3
      local.get 4
      i32.const 2
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 15
      i64.load
      local.get 3
      local.get 4
      i32.const 6
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 16
      i64.load
      local.tee 24
      call 53
      local.set 23
      local.get 3
      local.get 4
      i32.const 14
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 11
      i64.load
      local.get 23
      i64.xor
      i32.const 32
      call 29
      local.set 22
      local.get 11
      local.get 22
      local.get 23
      local.get 24
      local.get 3
      local.get 4
      i32.const 10
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 17
      i64.load
      local.get 22
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 28
      i64.xor
      i32.const 16
      call 29
      local.tee 24
      i64.store
      local.get 22
      local.get 23
      local.get 24
      call 53
      local.tee 27
      i64.xor
      i32.const 63
      call 29
      local.set 23
      local.get 3
      local.get 4
      i32.const 3
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 18
      i64.load
      local.get 3
      local.get 4
      i32.const 7
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 19
      i64.load
      local.tee 24
      call 53
      local.set 22
      local.get 3
      local.get 4
      i32.const 15
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 20
      i64.load
      local.get 22
      i64.xor
      i32.const 32
      call 29
      local.tee 25
      local.get 22
      local.get 24
      local.get 3
      local.get 4
      i32.const 11
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 4
      i64.load
      local.get 25
      call 53
      local.tee 24
      i64.xor
      i32.const 24
      call 29
      local.tee 25
      call 53
      local.tee 29
      i64.xor
      i32.const 16
      call 29
      local.set 22
      local.get 25
      local.get 24
      local.get 22
      call 53
      local.tee 25
      i64.xor
      i32.const 63
      call 29
      local.set 24
      local.get 21
      local.get 27
      local.get 22
      local.get 5
      i64.load
      local.get 21
      call 53
      local.tee 22
      i64.xor
      i32.const 32
      call 29
      local.tee 27
      call 53
      local.tee 30
      i64.xor
      i32.const 24
      call 29
      local.set 21
      local.get 5
      local.get 22
      local.get 21
      call 53
      local.tee 22
      i64.store
      local.get 20
      local.get 27
      local.get 22
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 17
      local.get 30
      local.get 22
      call 53
      local.tee 22
      i64.store
      local.get 14
      local.get 21
      local.get 22
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 13
      local.get 26
      local.get 23
      call 53
      local.tee 21
      local.get 23
      local.get 25
      local.get 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.tee 21
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 26
      i64.store
      local.get 7
      local.get 21
      local.get 26
      i64.xor
      i32.const 16
      call 29
      local.tee 21
      i64.store
      local.get 4
      local.get 23
      local.get 21
      call 53
      local.tee 21
      i64.store
      local.get 16
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 28
      local.get 24
      call 53
      local.set 21
      local.get 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 15
      local.get 21
      local.get 24
      local.get 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 9
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 19
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 29
      local.get 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 11
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 18
      local.get 21
      local.get 22
      local.get 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 11
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 10
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
    end
    loop ;; label = @1
      local.get 3
      local.get 0
      i32.const 1
      i32.shl
      local.tee 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i64.load
      local.get 3
      local.get 4
      i32.const 32
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 96
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 5
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 64
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 7
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 3
      local.get 4
      i32.const 1
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 13
      i64.load
      local.get 3
      local.get 4
      i32.const 33
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 14
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 97
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 9
      local.get 23
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 65
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 23
      call 53
      local.tee 26
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 10
      local.get 21
      local.get 22
      call 53
      local.tee 21
      i64.store
      local.get 23
      local.get 21
      i64.xor
      i32.const 63
      call 29
      local.set 21
      local.get 3
      local.get 4
      i32.const 16
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 15
      i64.load
      local.get 3
      local.get 4
      i32.const 48
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 16
      i64.load
      local.tee 24
      call 53
      local.set 23
      local.get 3
      local.get 4
      i32.const 112
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 11
      i64.load
      local.get 23
      i64.xor
      i32.const 32
      call 29
      local.set 22
      local.get 11
      local.get 22
      local.get 23
      local.get 24
      local.get 3
      local.get 4
      i32.const 80
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 17
      i64.load
      local.get 22
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 28
      i64.xor
      i32.const 16
      call 29
      local.tee 24
      i64.store
      local.get 22
      local.get 23
      local.get 24
      call 53
      local.tee 27
      i64.xor
      i32.const 63
      call 29
      local.set 23
      local.get 3
      local.get 4
      i32.const 17
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 18
      i64.load
      local.get 3
      local.get 4
      i32.const 49
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 19
      i64.load
      local.tee 24
      call 53
      local.set 22
      local.get 3
      local.get 4
      i32.const 113
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 20
      i64.load
      local.get 22
      i64.xor
      i32.const 32
      call 29
      local.tee 25
      local.get 22
      local.get 24
      local.get 3
      local.get 4
      i32.const 81
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 4
      i64.load
      local.get 25
      call 53
      local.tee 24
      i64.xor
      i32.const 24
      call 29
      local.tee 25
      call 53
      local.tee 29
      i64.xor
      i32.const 16
      call 29
      local.set 22
      local.get 25
      local.get 24
      local.get 22
      call 53
      local.tee 25
      i64.xor
      i32.const 63
      call 29
      local.set 24
      local.get 21
      local.get 27
      local.get 22
      local.get 5
      i64.load
      local.get 21
      call 53
      local.tee 22
      i64.xor
      i32.const 32
      call 29
      local.tee 27
      call 53
      local.tee 30
      i64.xor
      i32.const 24
      call 29
      local.set 21
      local.get 5
      local.get 22
      local.get 21
      call 53
      local.tee 22
      i64.store
      local.get 20
      local.get 27
      local.get 22
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 17
      local.get 30
      local.get 22
      call 53
      local.tee 22
      i64.store
      local.get 14
      local.get 21
      local.get 22
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 13
      local.get 26
      local.get 23
      call 53
      local.tee 21
      local.get 23
      local.get 25
      local.get 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.tee 21
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 26
      i64.store
      local.get 7
      local.get 21
      local.get 26
      i64.xor
      i32.const 16
      call 29
      local.tee 21
      i64.store
      local.get 4
      local.get 23
      local.get 21
      call 53
      local.tee 21
      i64.store
      local.get 16
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 28
      local.get 24
      call 53
      local.set 21
      local.get 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 15
      local.get 21
      local.get 24
      local.get 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 9
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 19
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 29
      local.get 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 11
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 18
      local.get 21
      local.get 22
      local.get 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 11
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 10
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 1
    call 34
    local.get 2
    local.get 3
    call 35
    local.get 12
    global.set 6
  )
  (func (;53;) (type 13) (param i64 i64) (result i64)
    local.get 1
    local.get 0
    i64.add
    local.get 0
    i64.const 1
    i64.shl
    i64.const 8589934590
    i64.and
    local.get 1
    i64.const 4294967295
    i64.and
    i64.mul
    i64.add
  )
  (func (;54;) (type 12) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 6
    local.set 12
    global.get 6
    i32.const 2048
    i32.add
    global.set 6
    local.get 12
    i32.const 1024
    i32.add
    local.tee 3
    local.get 1
    call 34
    local.get 3
    local.get 0
    call 35
    local.get 12
    local.tee 1
    local.get 3
    call 34
    local.get 1
    local.get 2
    call 35
    i32.const 0
    local.set 0
    loop ;; label = @1
      local.get 3
      local.get 0
      i32.const 4
      i32.shl
      local.tee 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i64.load
      local.get 3
      local.get 4
      i32.const 4
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 12
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 5
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 8
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 7
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 3
      local.get 4
      i32.const 1
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 13
      i64.load
      local.get 3
      local.get 4
      i32.const 5
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 14
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 13
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 9
      local.get 23
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 9
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 23
      call 53
      local.tee 26
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 10
      local.get 21
      local.get 22
      call 53
      local.tee 21
      i64.store
      local.get 23
      local.get 21
      i64.xor
      i32.const 63
      call 29
      local.set 21
      local.get 3
      local.get 4
      i32.const 2
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 15
      i64.load
      local.get 3
      local.get 4
      i32.const 6
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 16
      i64.load
      local.tee 24
      call 53
      local.set 23
      local.get 3
      local.get 4
      i32.const 14
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 11
      i64.load
      local.get 23
      i64.xor
      i32.const 32
      call 29
      local.set 22
      local.get 11
      local.get 22
      local.get 23
      local.get 24
      local.get 3
      local.get 4
      i32.const 10
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 17
      i64.load
      local.get 22
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 28
      i64.xor
      i32.const 16
      call 29
      local.tee 24
      i64.store
      local.get 22
      local.get 23
      local.get 24
      call 53
      local.tee 27
      i64.xor
      i32.const 63
      call 29
      local.set 23
      local.get 3
      local.get 4
      i32.const 3
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 18
      i64.load
      local.get 3
      local.get 4
      i32.const 7
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 19
      i64.load
      local.tee 24
      call 53
      local.set 22
      local.get 3
      local.get 4
      i32.const 15
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 20
      i64.load
      local.get 22
      i64.xor
      i32.const 32
      call 29
      local.tee 25
      local.get 22
      local.get 24
      local.get 3
      local.get 4
      i32.const 11
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 4
      i64.load
      local.get 25
      call 53
      local.tee 24
      i64.xor
      i32.const 24
      call 29
      local.tee 25
      call 53
      local.tee 29
      i64.xor
      i32.const 16
      call 29
      local.set 22
      local.get 25
      local.get 24
      local.get 22
      call 53
      local.tee 25
      i64.xor
      i32.const 63
      call 29
      local.set 24
      local.get 21
      local.get 27
      local.get 22
      local.get 5
      i64.load
      local.get 21
      call 53
      local.tee 22
      i64.xor
      i32.const 32
      call 29
      local.tee 27
      call 53
      local.tee 30
      i64.xor
      i32.const 24
      call 29
      local.set 21
      local.get 5
      local.get 22
      local.get 21
      call 53
      local.tee 22
      i64.store
      local.get 20
      local.get 27
      local.get 22
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 17
      local.get 30
      local.get 22
      call 53
      local.tee 22
      i64.store
      local.get 14
      local.get 21
      local.get 22
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 13
      local.get 26
      local.get 23
      call 53
      local.tee 21
      local.get 23
      local.get 25
      local.get 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.tee 21
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 26
      i64.store
      local.get 7
      local.get 21
      local.get 26
      i64.xor
      i32.const 16
      call 29
      local.tee 21
      i64.store
      local.get 4
      local.get 23
      local.get 21
      call 53
      local.tee 21
      i64.store
      local.get 16
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 28
      local.get 24
      call 53
      local.set 21
      local.get 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 15
      local.get 21
      local.get 24
      local.get 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 9
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 19
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 29
      local.get 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 11
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 18
      local.get 21
      local.get 22
      local.get 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 11
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 10
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
      i32.const 0
      local.set 0
    end
    loop ;; label = @1
      local.get 3
      local.get 0
      i32.const 1
      i32.shl
      local.tee 4
      i32.const 3
      i32.shl
      i32.add
      local.tee 5
      i64.load
      local.get 3
      local.get 4
      i32.const 32
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 96
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 5
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 64
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 7
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 3
      local.get 4
      i32.const 1
      i32.or
      i32.const 3
      i32.shl
      i32.add
      local.tee 13
      i64.load
      local.get 3
      local.get 4
      i32.const 33
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 14
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 3
      local.get 4
      i32.const 97
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 9
      local.get 23
      local.get 21
      local.get 22
      local.get 3
      local.get 4
      i32.const 65
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 23
      call 53
      local.tee 26
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 10
      local.get 21
      local.get 22
      call 53
      local.tee 21
      i64.store
      local.get 23
      local.get 21
      i64.xor
      i32.const 63
      call 29
      local.set 21
      local.get 3
      local.get 4
      i32.const 16
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 15
      i64.load
      local.get 3
      local.get 4
      i32.const 48
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 16
      i64.load
      local.tee 24
      call 53
      local.set 23
      local.get 3
      local.get 4
      i32.const 112
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 11
      i64.load
      local.get 23
      i64.xor
      i32.const 32
      call 29
      local.set 22
      local.get 11
      local.get 22
      local.get 23
      local.get 24
      local.get 3
      local.get 4
      i32.const 80
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 17
      i64.load
      local.get 22
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 28
      i64.xor
      i32.const 16
      call 29
      local.tee 24
      i64.store
      local.get 22
      local.get 23
      local.get 24
      call 53
      local.tee 27
      i64.xor
      i32.const 63
      call 29
      local.set 23
      local.get 3
      local.get 4
      i32.const 17
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 18
      i64.load
      local.get 3
      local.get 4
      i32.const 49
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 19
      i64.load
      local.tee 24
      call 53
      local.set 22
      local.get 3
      local.get 4
      i32.const 113
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 20
      i64.load
      local.get 22
      i64.xor
      i32.const 32
      call 29
      local.tee 25
      local.get 22
      local.get 24
      local.get 3
      local.get 4
      i32.const 81
      i32.add
      i32.const 3
      i32.shl
      i32.add
      local.tee 4
      i64.load
      local.get 25
      call 53
      local.tee 24
      i64.xor
      i32.const 24
      call 29
      local.tee 25
      call 53
      local.tee 29
      i64.xor
      i32.const 16
      call 29
      local.set 22
      local.get 25
      local.get 24
      local.get 22
      call 53
      local.tee 25
      i64.xor
      i32.const 63
      call 29
      local.set 24
      local.get 21
      local.get 27
      local.get 22
      local.get 5
      i64.load
      local.get 21
      call 53
      local.tee 22
      i64.xor
      i32.const 32
      call 29
      local.tee 27
      call 53
      local.tee 30
      i64.xor
      i32.const 24
      call 29
      local.set 21
      local.get 5
      local.get 22
      local.get 21
      call 53
      local.tee 22
      i64.store
      local.get 20
      local.get 27
      local.get 22
      i64.xor
      i32.const 16
      call 29
      local.tee 22
      i64.store
      local.get 17
      local.get 30
      local.get 22
      call 53
      local.tee 22
      i64.store
      local.get 14
      local.get 21
      local.get 22
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 13
      local.get 26
      local.get 23
      call 53
      local.tee 21
      local.get 23
      local.get 25
      local.get 7
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.tee 21
      call 53
      local.tee 23
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 26
      i64.store
      local.get 7
      local.get 21
      local.get 26
      i64.xor
      i32.const 16
      call 29
      local.tee 21
      i64.store
      local.get 4
      local.get 23
      local.get 21
      call 53
      local.tee 21
      i64.store
      local.get 16
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 28
      local.get 24
      call 53
      local.set 21
      local.get 9
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 15
      local.get 21
      local.get 24
      local.get 8
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 9
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 8
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 19
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 29
      local.get 6
      i64.load
      local.tee 22
      call 53
      local.set 21
      local.get 11
      i64.load
      local.get 21
      i64.xor
      i32.const 32
      call 29
      local.set 23
      local.get 18
      local.get 21
      local.get 22
      local.get 10
      i64.load
      local.get 23
      call 53
      local.tee 21
      i64.xor
      i32.const 24
      call 29
      local.tee 22
      call 53
      local.tee 24
      i64.store
      local.get 11
      local.get 23
      local.get 24
      i64.xor
      i32.const 16
      call 29
      local.tee 23
      i64.store
      local.get 10
      local.get 21
      local.get 23
      call 53
      local.tee 21
      i64.store
      local.get 6
      local.get 22
      local.get 21
      i64.xor
      i32.const 63
      call 29
      i64.store
      local.get 0
      i32.const 1
      i32.add
      local.tee 0
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 1
    call 34
    local.get 2
    local.get 3
    call 35
    local.get 12
    global.set 6
  )
  (func (;55;) (type 12) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 6
    local.set 4
    global.get 6
    i32.const 4096
    i32.add
    global.set 6
    local.get 4
    i32.const 1024
    i32.add
    local.set 5
    local.get 4
    local.set 6
    local.get 4
    i32.const 3072
    i32.add
    local.tee 7
    i32.const 0
    call 33
    local.get 4
    i32.const 2048
    i32.add
    local.tee 3
    i32.const 0
    call 33
    local.get 0
    i32.const 0
    i32.ne
    local.get 1
    i32.const 0
    i32.ne
    i32.and
    if ;; label = @1
      local.get 3
      local.get 1
      i32.load
      i64.extend_i32_u
      i64.store
      local.get 3
      local.get 1
      i32.load offset=4
      i64.extend_i32_u
      i64.store offset=8
      local.get 3
      local.get 1
      i32.load8_u offset=8
      i64.extend_i32_u
      i64.store offset=16
      local.get 3
      local.get 0
      i32.load offset=12
      i64.extend_i32_u
      i64.store offset=24
      local.get 3
      local.get 0
      i32.load offset=8
      i64.extend_i32_u
      i64.store offset=32
      local.get 3
      local.get 0
      i32.load offset=32
      i64.extend_i32_u
      i64.store offset=40
      local.get 0
      i32.const 16
      i32.add
      local.tee 9
      i32.load
      local.tee 0
      if ;; label = @2
        local.get 3
        i32.const 48
        i32.add
        local.set 8
        i32.const 0
        local.set 1
        loop ;; label = @3
          local.get 1
          i32.const 127
          i32.and
          local.tee 10
          i32.eqz
          if ;; label = @4
            local.get 8
            local.get 8
            i64.load
            i64.const 1
            i64.add
            i64.store
            local.get 6
            i32.const 0
            call 33
            local.get 5
            i32.const 0
            call 33
            local.get 7
            local.get 3
            local.get 6
            call 54
            local.get 7
            local.get 6
            local.get 5
            call 54
            local.get 9
            i32.load
            local.set 0
          end
          local.get 2
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.get 5
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          i64.load
          i64.store
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
    end
    local.get 4
    global.set 6
  )
  (func (;56;) (type 5) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    local.get 0
    if ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 1
      i32.eq
      local.set 9
      local.get 0
      i32.const 16
      i32.add
      local.tee 10
      i32.load
      local.tee 4
      i32.const 3
      i32.shl
      call 58
      local.tee 7
      if ;; label = @2
        local.get 9
        if ;; label = @3
          local.get 0
          local.get 1
          local.get 7
          call 55
          local.get 10
          i32.load
          local.set 4
        end
        i32.const 2
        i32.const 0
        local.get 1
        i32.load
        i32.eqz
        local.get 1
        i32.const 8
        i32.add
        local.tee 13
        i32.load8_s
        local.tee 6
        i32.eqz
        i32.and
        select
        local.tee 5
        local.get 0
        i32.const 20
        i32.add
        local.tee 11
        i32.load
        local.tee 3
        local.get 1
        i32.const 4
        i32.add
        local.tee 12
        i32.load
        i32.mul
        i32.add
        local.get 4
        local.get 6
        i32.const 255
        i32.and
        i32.mul
        i32.add
        local.set 2
        block ;; label = @3
          local.get 5
          local.get 4
          i32.lt_u
          if ;; label = @4
            local.get 0
            i32.const 24
            i32.add
            local.set 14
            local.get 1
            i32.const 12
            i32.add
            local.set 15
            local.get 0
            i32.const 4
            i32.add
            local.set 16
            local.get 2
            local.set 6
            local.get 5
            local.set 4
            i32.const -1
            local.get 3
            i32.const -1
            i32.add
            local.get 2
            local.get 3
            i32.rem_u
            select
            local.get 2
            i32.add
            local.set 2
            loop ;; label = @5
              local.get 6
              i32.const -1
              i32.add
              local.get 2
              local.get 6
              local.get 3
              i32.rem_u
              i32.const 1
              i32.eq
              select
              local.set 3
              local.get 9
              if (result i32) ;; label = @6
                local.get 7
                local.get 4
                i32.const 3
                i32.shl
                i32.add
              else
                local.get 0
                i32.load
                local.get 3
                i32.const 10
                i32.shl
                i32.add
              end
              local.tee 2
              i64.load
              local.tee 18
              i64.const 32
              i64.shr_u
              local.get 14
              i32.load
              i64.extend_i32_u
              i64.rem_u
              local.set 17
              local.get 1
              i32.load
              i32.eqz
              if ;; label = @6
                local.get 13
                i32.load8_s
                i32.eqz
                if ;; label = @7
                  local.get 12
                  i32.load
                  i64.extend_i32_u
                  local.set 17
                end
              end
              local.get 15
              local.get 4
              i32.store
              local.get 0
              local.get 1
              local.get 18
              i32.wrap_i64
              local.get 17
              local.get 12
              i32.load
              i64.extend_i32_u
              i64.eq
              call 41
              local.set 5
              local.get 0
              i32.load
              local.tee 2
              local.get 11
              i32.load
              i64.extend_i32_u
              local.get 17
              i64.mul
              i32.wrap_i64
              i32.const 10
              i32.shl
              i32.add
              local.get 5
              i32.const 10
              i32.shl
              i32.add
              local.set 5
              local.get 2
              local.get 6
              i32.const 10
              i32.shl
              i32.add
              local.set 8
              local.get 16
              i32.load
              i32.const 16
              i32.eq
              if ;; label = @6
                local.get 2
                local.get 3
                i32.const 10
                i32.shl
                i32.add
                local.get 5
                local.get 8
                call 52
              else
                local.get 2
                local.get 3
                i32.const 10
                i32.shl
                i32.add
                local.set 2
                local.get 1
                i32.load
                if ;; label = @7
                  local.get 2
                  local.get 5
                  local.get 8
                  call 54
                else
                  local.get 2
                  local.get 5
                  local.get 8
                  call 52
                end
              end
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 10
              i32.load
              i32.ge_u
              br_if 2 (;@3;)
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 3
              i32.const 1
              i32.add
              local.set 2
              local.get 11
              i32.load
              local.set 3
              br 0 (;@5;)
            end
            unreachable
          end
        end
        local.get 7
        call 59
      end
    end
  )
  (func (;57;) (type 4) (param i32) (result i32)
    local.get 0
    i32.const 0
    call 3
  )
  (func (;58;) (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block ;; label = @1
      block ;; label = @2
        block ;; label = @3
          global.get 6
          local.set 10
          global.get 6
          i32.const 16
          i32.add
          global.set 6
          local.get 10
          local.set 8
          block ;; label = @4
            local.get 0
            i32.const 245
            i32.lt_u
            if ;; label = @5
              i32.const 3128
              i32.load
              local.tee 7
              i32.const 16
              local.get 0
              i32.const 11
              i32.add
              i32.const -8
              i32.and
              local.get 0
              i32.const 11
              i32.lt_u
              select
              local.tee 3
              i32.const 3
              i32.shr_u
              local.tee 0
              i32.shr_u
              local.tee 1
              i32.const 3
              i32.and
              if ;; label = @6
                local.get 1
                i32.const 1
                i32.and
                i32.const 1
                i32.xor
                local.get 0
                i32.add
                local.tee 1
                i32.const 3
                i32.shl
                i32.const 3168
                i32.add
                local.tee 3
                i32.const 8
                i32.add
                local.tee 4
                i32.load
                local.tee 2
                i32.const 8
                i32.add
                local.tee 5
                i32.load
                local.set 0
                local.get 3
                local.get 0
                i32.eq
                if ;; label = @7
                  i32.const 3128
                  local.get 7
                  i32.const 1
                  local.get 1
                  i32.shl
                  i32.const -1
                  i32.xor
                  i32.and
                  i32.store
                else
                  local.get 0
                  local.get 3
                  i32.store offset=12
                  local.get 4
                  local.get 0
                  i32.store
                end
                local.get 2
                local.get 1
                i32.const 3
                i32.shl
                local.tee 0
                i32.const 3
                i32.or
                i32.store offset=4
                local.get 2
                local.get 0
                i32.add
                i32.const 4
                i32.add
                local.tee 0
                local.get 0
                i32.load
                i32.const 1
                i32.or
                i32.store
                local.get 10
                global.set 6
                local.get 5
                return
              end
              local.get 3
              i32.const 3136
              i32.load
              local.tee 9
              i32.gt_u
              if ;; label = @6
                local.get 1
                if ;; label = @7
                  local.get 1
                  local.get 0
                  i32.shl
                  i32.const 2
                  local.get 0
                  i32.shl
                  local.tee 0
                  i32.const 0
                  local.get 0
                  i32.sub
                  i32.or
                  i32.and
                  local.tee 0
                  i32.const 0
                  local.get 0
                  i32.sub
                  i32.and
                  i32.const -1
                  i32.add
                  local.tee 1
                  i32.const 12
                  i32.shr_u
                  i32.const 16
                  i32.and
                  local.set 0
                  local.get 1
                  local.get 0
                  i32.shr_u
                  local.tee 1
                  i32.const 5
                  i32.shr_u
                  i32.const 8
                  i32.and
                  local.tee 2
                  local.get 0
                  i32.or
                  local.get 1
                  local.get 2
                  i32.shr_u
                  local.tee 0
                  i32.const 2
                  i32.shr_u
                  i32.const 4
                  i32.and
                  local.tee 1
                  i32.or
                  local.get 0
                  local.get 1
                  i32.shr_u
                  local.tee 0
                  i32.const 1
                  i32.shr_u
                  i32.const 2
                  i32.and
                  local.tee 1
                  i32.or
                  local.get 0
                  local.get 1
                  i32.shr_u
                  local.tee 0
                  i32.const 1
                  i32.shr_u
                  i32.const 1
                  i32.and
                  local.tee 1
                  i32.or
                  local.get 0
                  local.get 1
                  i32.shr_u
                  i32.add
                  local.tee 1
                  i32.const 3
                  i32.shl
                  i32.const 3168
                  i32.add
                  local.tee 2
                  i32.const 8
                  i32.add
                  local.tee 5
                  i32.load
                  local.tee 4
                  i32.const 8
                  i32.add
                  local.tee 6
                  i32.load
                  local.set 0
                  local.get 2
                  local.get 0
                  i32.eq
                  if ;; label = @8
                    i32.const 3128
                    local.get 7
                    i32.const 1
                    local.get 1
                    i32.shl
                    i32.const -1
                    i32.xor
                    i32.and
                    local.tee 0
                    i32.store
                  else
                    local.get 0
                    local.get 2
                    i32.store offset=12
                    local.get 5
                    local.get 0
                    i32.store
                    local.get 7
                    local.set 0
                  end
                  local.get 4
                  local.get 3
                  i32.const 3
                  i32.or
                  i32.store offset=4
                  local.get 4
                  local.get 3
                  i32.add
                  local.tee 5
                  local.get 1
                  i32.const 3
                  i32.shl
                  local.get 3
                  i32.sub
                  local.tee 4
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 5
                  local.get 4
                  i32.add
                  local.get 4
                  i32.store
                  local.get 9
                  if ;; label = @8
                    i32.const 3148
                    i32.load
                    local.set 2
                    local.get 9
                    i32.const 3
                    i32.shr_u
                    local.tee 3
                    i32.const 3
                    i32.shl
                    i32.const 3168
                    i32.add
                    local.set 1
                    local.get 0
                    i32.const 1
                    local.get 3
                    i32.shl
                    local.tee 3
                    i32.and
                    if (result i32) ;; label = @9
                      local.get 1
                      i32.const 8
                      i32.add
                      local.tee 3
                      i32.load
                    else
                      i32.const 3128
                      local.get 0
                      local.get 3
                      i32.or
                      i32.store
                      local.get 1
                      i32.const 8
                      i32.add
                      local.set 3
                      local.get 1
                    end
                    local.set 0
                    local.get 3
                    local.get 2
                    i32.store
                    local.get 0
                    local.get 2
                    i32.store offset=12
                    local.get 2
                    local.get 0
                    i32.store offset=8
                    local.get 2
                    local.get 1
                    i32.store offset=12
                  end
                  i32.const 3136
                  local.get 4
                  i32.store
                  i32.const 3148
                  local.get 5
                  i32.store
                  local.get 10
                  global.set 6
                  local.get 6
                  return
                end
                i32.const 3132
                i32.load
                local.tee 11
                if ;; label = @7
                  local.get 11
                  i32.const 0
                  local.get 11
                  i32.sub
                  i32.and
                  i32.const -1
                  i32.add
                  local.tee 1
                  i32.const 12
                  i32.shr_u
                  i32.const 16
                  i32.and
                  local.set 0
                  local.get 1
                  local.get 0
                  i32.shr_u
                  local.tee 1
                  i32.const 5
                  i32.shr_u
                  i32.const 8
                  i32.and
                  local.tee 2
                  local.get 0
                  i32.or
                  local.get 1
                  local.get 2
                  i32.shr_u
                  local.tee 0
                  i32.const 2
                  i32.shr_u
                  i32.const 4
                  i32.and
                  local.tee 1
                  i32.or
                  local.get 0
                  local.get 1
                  i32.shr_u
                  local.tee 0
                  i32.const 1
                  i32.shr_u
                  i32.const 2
                  i32.and
                  local.tee 1
                  i32.or
                  local.get 0
                  local.get 1
                  i32.shr_u
                  local.tee 0
                  i32.const 1
                  i32.shr_u
                  i32.const 1
                  i32.and
                  local.tee 1
                  i32.or
                  local.get 0
                  local.get 1
                  i32.shr_u
                  i32.add
                  i32.const 2
                  i32.shl
                  i32.const 3432
                  i32.add
                  i32.load
                  local.tee 2
                  i32.load offset=4
                  i32.const -8
                  i32.and
                  local.get 3
                  i32.sub
                  local.set 1
                  local.get 2
                  i32.const 16
                  i32.add
                  local.get 2
                  i32.load offset=16
                  i32.eqz
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 0
                  if ;; label = @8
                    loop ;; label = @9
                      local.get 0
                      i32.load offset=4
                      i32.const -8
                      i32.and
                      local.get 3
                      i32.sub
                      local.tee 5
                      local.get 1
                      i32.lt_u
                      local.set 4
                      local.get 5
                      local.get 1
                      local.get 4
                      select
                      local.set 1
                      local.get 0
                      local.get 2
                      local.get 4
                      select
                      local.set 2
                      local.get 0
                      i32.const 16
                      i32.add
                      local.get 0
                      i32.load offset=16
                      i32.eqz
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 0
                      br_if 0 (;@9;)
                      local.get 1
                      local.set 4
                    end
                  else
                    local.get 1
                    local.set 4
                  end
                  local.get 2
                  local.get 2
                  local.get 3
                  i32.add
                  local.tee 12
                  i32.lt_u
                  if ;; label = @8
                    local.get 2
                    i32.load offset=24
                    local.set 8
                    block ;; label = @9
                      local.get 2
                      i32.load offset=12
                      local.tee 0
                      local.get 2
                      i32.eq
                      if ;; label = @10
                        local.get 2
                        i32.const 20
                        i32.add
                        local.tee 1
                        i32.load
                        local.tee 0
                        i32.eqz
                        if ;; label = @11
                          local.get 2
                          i32.const 16
                          i32.add
                          local.tee 1
                          i32.load
                          local.tee 0
                          i32.eqz
                          if ;; label = @12
                            i32.const 0
                            local.set 0
                            br 3 (;@9;)
                          end
                        end
                        loop ;; label = @11
                          local.get 0
                          i32.const 20
                          i32.add
                          local.tee 5
                          i32.load
                          local.tee 6
                          if ;; label = @12
                            local.get 6
                            local.set 0
                            local.get 5
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.const 16
                          i32.add
                          local.tee 5
                          i32.load
                          local.tee 6
                          if ;; label = @12
                            local.get 6
                            local.set 0
                            local.get 5
                            local.set 1
                            br 1 (;@11;)
                          end
                        end
                        local.get 1
                        i32.const 0
                        i32.store
                      else
                        local.get 2
                        i32.load offset=8
                        local.tee 1
                        local.get 0
                        i32.store offset=12
                        local.get 0
                        local.get 1
                        i32.store offset=8
                      end
                    end
                    block ;; label = @9
                      local.get 8
                      if ;; label = @10
                        local.get 2
                        local.get 2
                        i32.load offset=28
                        local.tee 1
                        i32.const 2
                        i32.shl
                        i32.const 3432
                        i32.add
                        local.tee 5
                        i32.load
                        i32.eq
                        if ;; label = @11
                          local.get 5
                          local.get 0
                          i32.store
                          local.get 0
                          i32.eqz
                          if ;; label = @12
                            i32.const 3132
                            local.get 11
                            i32.const 1
                            local.get 1
                            i32.shl
                            i32.const -1
                            i32.xor
                            i32.and
                            i32.store
                            br 3 (;@9;)
                          end
                        else
                          local.get 8
                          i32.const 16
                          i32.add
                          local.get 8
                          i32.load offset=16
                          local.get 2
                          i32.ne
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 0
                          i32.store
                          local.get 0
                          i32.eqz
                          br_if 2 (;@9;)
                        end
                        local.get 0
                        local.get 8
                        i32.store offset=24
                        local.get 2
                        i32.load offset=16
                        local.tee 1
                        if ;; label = @11
                          local.get 0
                          local.get 1
                          i32.store offset=16
                          local.get 1
                          local.get 0
                          i32.store offset=24
                        end
                        local.get 2
                        i32.load offset=20
                        local.tee 1
                        if ;; label = @11
                          local.get 0
                          local.get 1
                          i32.store offset=20
                          local.get 1
                          local.get 0
                          i32.store offset=24
                        end
                      end
                    end
                    local.get 4
                    i32.const 16
                    i32.lt_u
                    if ;; label = @9
                      local.get 2
                      local.get 4
                      local.get 3
                      i32.add
                      local.tee 0
                      i32.const 3
                      i32.or
                      i32.store offset=4
                      local.get 2
                      local.get 0
                      i32.add
                      i32.const 4
                      i32.add
                      local.tee 0
                      local.get 0
                      i32.load
                      i32.const 1
                      i32.or
                      i32.store
                    else
                      local.get 2
                      local.get 3
                      i32.const 3
                      i32.or
                      i32.store offset=4
                      local.get 12
                      local.get 4
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 12
                      local.get 4
                      i32.add
                      local.get 4
                      i32.store
                      local.get 9
                      if ;; label = @10
                        i32.const 3148
                        i32.load
                        local.set 5
                        local.get 9
                        i32.const 3
                        i32.shr_u
                        local.tee 1
                        i32.const 3
                        i32.shl
                        i32.const 3168
                        i32.add
                        local.set 0
                        local.get 7
                        i32.const 1
                        local.get 1
                        i32.shl
                        local.tee 1
                        i32.and
                        if (result i32) ;; label = @11
                          local.get 0
                          i32.const 8
                          i32.add
                          local.tee 3
                          i32.load
                        else
                          i32.const 3128
                          local.get 7
                          local.get 1
                          i32.or
                          i32.store
                          local.get 0
                          i32.const 8
                          i32.add
                          local.set 3
                          local.get 0
                        end
                        local.set 1
                        local.get 3
                        local.get 5
                        i32.store
                        local.get 1
                        local.get 5
                        i32.store offset=12
                        local.get 5
                        local.get 1
                        i32.store offset=8
                        local.get 5
                        local.get 0
                        i32.store offset=12
                      end
                      i32.const 3136
                      local.get 4
                      i32.store
                      i32.const 3148
                      local.get 12
                      i32.store
                    end
                    local.get 10
                    global.set 6
                    local.get 2
                    i32.const 8
                    i32.add
                    return
                  else
                    local.get 3
                    local.set 0
                  end
                else
                  local.get 3
                  local.set 0
                end
              else
                local.get 3
                local.set 0
              end
            else
              local.get 0
              i32.const -65
              i32.gt_u
              if ;; label = @6
                i32.const -1
                local.set 0
              else
                local.get 0
                i32.const 11
                i32.add
                local.tee 0
                i32.const -8
                i32.and
                local.set 2
                i32.const 3132
                i32.load
                local.tee 4
                if ;; label = @7
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  local.tee 0
                  if (result i32) ;; label = @8
                    local.get 2
                    i32.const 16777215
                    i32.gt_u
                    if (result i32) ;; label = @9
                      i32.const 31
                    else
                      local.get 2
                      i32.const 14
                      local.get 0
                      local.get 0
                      i32.const 1048320
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 8
                      i32.and
                      local.tee 0
                      i32.shl
                      local.tee 1
                      i32.const 520192
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 4
                      i32.and
                      local.tee 3
                      local.get 0
                      i32.or
                      local.get 1
                      local.get 3
                      i32.shl
                      local.tee 0
                      i32.const 245760
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 2
                      i32.and
                      local.tee 1
                      i32.or
                      i32.sub
                      local.get 0
                      local.get 1
                      i32.shl
                      i32.const 15
                      i32.shr_u
                      i32.add
                      local.tee 0
                      i32.const 7
                      i32.add
                      i32.shr_u
                      i32.const 1
                      i32.and
                      local.get 0
                      i32.const 1
                      i32.shl
                      i32.or
                    end
                  else
                    i32.const 0
                  end
                  local.set 9
                  i32.const 0
                  local.get 2
                  i32.sub
                  local.set 3
                  block ;; label = @8
                    block ;; label = @9
                      local.get 9
                      i32.const 2
                      i32.shl
                      i32.const 3432
                      i32.add
                      i32.load
                      local.tee 0
                      if ;; label = @10
                        i32.const 0
                        local.set 1
                        local.get 2
                        i32.const 0
                        i32.const 25
                        local.get 9
                        i32.const 1
                        i32.shr_u
                        i32.sub
                        local.get 9
                        i32.const 31
                        i32.eq
                        select
                        i32.shl
                        local.set 6
                        i32.const 0
                        local.set 5
                        loop ;; label = @11
                          local.get 0
                          i32.load offset=4
                          i32.const -8
                          i32.and
                          local.get 2
                          i32.sub
                          local.tee 7
                          local.get 3
                          i32.lt_u
                          if ;; label = @12
                            local.get 7
                            if ;; label = @13
                              local.get 0
                              local.set 1
                              local.get 7
                              local.set 3
                            else
                              local.get 0
                              local.set 1
                              i32.const 0
                              local.set 3
                              br 4 (;@9;)
                            end
                          end
                          local.get 5
                          local.get 0
                          i32.load offset=20
                          local.tee 5
                          local.get 5
                          i32.eqz
                          local.get 5
                          local.get 0
                          i32.const 16
                          i32.add
                          local.get 6
                          i32.const 31
                          i32.shr_u
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 0
                          i32.eq
                          i32.or
                          select
                          local.set 5
                          local.get 6
                          local.get 0
                          i32.eqz
                          local.tee 7
                          i32.const 1
                          i32.xor
                          i32.shl
                          local.set 6
                          local.get 7
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                      else
                        i32.const 0
                        local.set 5
                        i32.const 0
                        local.set 1
                      end
                      local.get 5
                      i32.eqz
                      local.get 1
                      i32.eqz
                      i32.and
                      if (result i32) ;; label = @10
                        local.get 4
                        i32.const 2
                        local.get 9
                        i32.shl
                        local.tee 0
                        i32.const 0
                        local.get 0
                        i32.sub
                        i32.or
                        i32.and
                        local.tee 0
                        i32.eqz
                        if ;; label = @11
                          local.get 2
                          local.set 0
                          br 7 (;@4;)
                        end
                        local.get 0
                        i32.const 0
                        local.get 0
                        i32.sub
                        i32.and
                        i32.const -1
                        i32.add
                        local.tee 5
                        i32.const 12
                        i32.shr_u
                        i32.const 16
                        i32.and
                        local.set 0
                        i32.const 0
                        local.set 1
                        local.get 5
                        local.get 0
                        i32.shr_u
                        local.tee 5
                        i32.const 5
                        i32.shr_u
                        i32.const 8
                        i32.and
                        local.tee 6
                        local.get 0
                        i32.or
                        local.get 5
                        local.get 6
                        i32.shr_u
                        local.tee 0
                        i32.const 2
                        i32.shr_u
                        i32.const 4
                        i32.and
                        local.tee 5
                        i32.or
                        local.get 0
                        local.get 5
                        i32.shr_u
                        local.tee 0
                        i32.const 1
                        i32.shr_u
                        i32.const 2
                        i32.and
                        local.tee 5
                        i32.or
                        local.get 0
                        local.get 5
                        i32.shr_u
                        local.tee 0
                        i32.const 1
                        i32.shr_u
                        i32.const 1
                        i32.and
                        local.tee 5
                        i32.or
                        local.get 0
                        local.get 5
                        i32.shr_u
                        i32.add
                        i32.const 2
                        i32.shl
                        i32.const 3432
                        i32.add
                        i32.load
                      else
                        local.get 5
                      end
                      local.tee 0
                      br_if 0 (;@9;)
                      local.get 1
                      local.set 5
                      br 1 (;@8;)
                    end
                    loop ;; label = @9
                      local.get 0
                      i32.load offset=4
                      i32.const -8
                      i32.and
                      local.get 2
                      i32.sub
                      local.tee 6
                      local.get 3
                      i32.lt_u
                      local.set 5
                      local.get 6
                      local.get 3
                      local.get 5
                      select
                      local.set 3
                      local.get 0
                      local.get 1
                      local.get 5
                      select
                      local.set 1
                      local.get 0
                      i32.const 16
                      i32.add
                      local.get 0
                      i32.load offset=16
                      i32.eqz
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 0
                      br_if 0 (;@9;)
                      local.get 1
                      local.set 5
                    end
                  end
                  local.get 5
                  if ;; label = @8
                    local.get 3
                    i32.const 3136
                    i32.load
                    local.get 2
                    i32.sub
                    i32.lt_u
                    if ;; label = @9
                      local.get 5
                      local.get 5
                      local.get 2
                      i32.add
                      local.tee 8
                      i32.ge_u
                      br_if 6 (;@3;)
                      local.get 5
                      i32.load offset=24
                      local.set 9
                      block ;; label = @10
                        local.get 5
                        i32.load offset=12
                        local.tee 0
                        local.get 5
                        i32.eq
                        if ;; label = @11
                          local.get 5
                          i32.const 20
                          i32.add
                          local.tee 1
                          i32.load
                          local.tee 0
                          i32.eqz
                          if ;; label = @12
                            local.get 5
                            i32.const 16
                            i32.add
                            local.tee 1
                            i32.load
                            local.tee 0
                            i32.eqz
                            if ;; label = @13
                              i32.const 0
                              local.set 0
                              br 3 (;@10;)
                            end
                          end
                          loop ;; label = @12
                            local.get 0
                            i32.const 20
                            i32.add
                            local.tee 6
                            i32.load
                            local.tee 7
                            if ;; label = @13
                              local.get 7
                              local.set 0
                              local.get 6
                              local.set 1
                              br 1 (;@12;)
                            end
                            local.get 0
                            i32.const 16
                            i32.add
                            local.tee 6
                            i32.load
                            local.tee 7
                            if ;; label = @13
                              local.get 7
                              local.set 0
                              local.get 6
                              local.set 1
                              br 1 (;@12;)
                            end
                          end
                          local.get 1
                          i32.const 0
                          i32.store
                        else
                          local.get 5
                          i32.load offset=8
                          local.tee 1
                          local.get 0
                          i32.store offset=12
                          local.get 0
                          local.get 1
                          i32.store offset=8
                        end
                      end
                      block ;; label = @10
                        local.get 9
                        if (result i32) ;; label = @11
                          local.get 5
                          local.get 5
                          i32.load offset=28
                          local.tee 1
                          i32.const 2
                          i32.shl
                          i32.const 3432
                          i32.add
                          local.tee 6
                          i32.load
                          i32.eq
                          if ;; label = @12
                            local.get 6
                            local.get 0
                            i32.store
                            local.get 0
                            i32.eqz
                            if ;; label = @13
                              i32.const 3132
                              local.get 4
                              i32.const 1
                              local.get 1
                              i32.shl
                              i32.const -1
                              i32.xor
                              i32.and
                              local.tee 0
                              i32.store
                              br 3 (;@10;)
                            end
                          else
                            local.get 9
                            i32.const 16
                            i32.add
                            local.get 9
                            i32.load offset=16
                            local.get 5
                            i32.ne
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 0
                            i32.store
                            local.get 0
                            i32.eqz
                            if ;; label = @13
                              local.get 4
                              local.set 0
                              br 3 (;@10;)
                            end
                          end
                          local.get 0
                          local.get 9
                          i32.store offset=24
                          local.get 5
                          i32.load offset=16
                          local.tee 1
                          if ;; label = @12
                            local.get 0
                            local.get 1
                            i32.store offset=16
                            local.get 1
                            local.get 0
                            i32.store offset=24
                          end
                          local.get 5
                          i32.load offset=20
                          local.tee 1
                          if (result i32) ;; label = @12
                            local.get 0
                            local.get 1
                            i32.store offset=20
                            local.get 1
                            local.get 0
                            i32.store offset=24
                            local.get 4
                          else
                            local.get 4
                          end
                        else
                          local.get 4
                        end
                        local.set 0
                      end
                      block ;; label = @10
                        local.get 3
                        i32.const 16
                        i32.lt_u
                        if ;; label = @11
                          local.get 5
                          local.get 3
                          local.get 2
                          i32.add
                          local.tee 0
                          i32.const 3
                          i32.or
                          i32.store offset=4
                          local.get 5
                          local.get 0
                          i32.add
                          i32.const 4
                          i32.add
                          local.tee 0
                          local.get 0
                          i32.load
                          i32.const 1
                          i32.or
                          i32.store
                        else
                          local.get 5
                          local.get 2
                          i32.const 3
                          i32.or
                          i32.store offset=4
                          local.get 8
                          local.get 3
                          i32.const 1
                          i32.or
                          i32.store offset=4
                          local.get 8
                          local.get 3
                          i32.add
                          local.get 3
                          i32.store
                          local.get 3
                          i32.const 3
                          i32.shr_u
                          local.set 1
                          local.get 3
                          i32.const 256
                          i32.lt_u
                          if ;; label = @12
                            local.get 1
                            i32.const 3
                            i32.shl
                            i32.const 3168
                            i32.add
                            local.set 0
                            i32.const 3128
                            i32.load
                            local.tee 3
                            i32.const 1
                            local.get 1
                            i32.shl
                            local.tee 1
                            i32.and
                            if (result i32) ;; label = @13
                              local.get 0
                              i32.const 8
                              i32.add
                              local.tee 3
                              i32.load
                            else
                              i32.const 3128
                              local.get 3
                              local.get 1
                              i32.or
                              i32.store
                              local.get 0
                              i32.const 8
                              i32.add
                              local.set 3
                              local.get 0
                            end
                            local.set 1
                            local.get 3
                            local.get 8
                            i32.store
                            local.get 1
                            local.get 8
                            i32.store offset=12
                            local.get 8
                            local.get 1
                            i32.store offset=8
                            local.get 8
                            local.get 0
                            i32.store offset=12
                            br 2 (;@10;)
                          end
                          local.get 3
                          i32.const 8
                          i32.shr_u
                          local.tee 1
                          if (result i32) ;; label = @12
                            local.get 3
                            i32.const 16777215
                            i32.gt_u
                            if (result i32) ;; label = @13
                              i32.const 31
                            else
                              local.get 3
                              i32.const 14
                              local.get 1
                              local.get 1
                              i32.const 1048320
                              i32.add
                              i32.const 16
                              i32.shr_u
                              i32.const 8
                              i32.and
                              local.tee 1
                              i32.shl
                              local.tee 2
                              i32.const 520192
                              i32.add
                              i32.const 16
                              i32.shr_u
                              i32.const 4
                              i32.and
                              local.tee 4
                              local.get 1
                              i32.or
                              local.get 2
                              local.get 4
                              i32.shl
                              local.tee 1
                              i32.const 245760
                              i32.add
                              i32.const 16
                              i32.shr_u
                              i32.const 2
                              i32.and
                              local.tee 2
                              i32.or
                              i32.sub
                              local.get 1
                              local.get 2
                              i32.shl
                              i32.const 15
                              i32.shr_u
                              i32.add
                              local.tee 1
                              i32.const 7
                              i32.add
                              i32.shr_u
                              i32.const 1
                              i32.and
                              local.get 1
                              i32.const 1
                              i32.shl
                              i32.or
                            end
                          else
                            i32.const 0
                          end
                          local.tee 1
                          i32.const 2
                          i32.shl
                          i32.const 3432
                          i32.add
                          local.set 2
                          local.get 8
                          local.get 1
                          i32.store offset=28
                          local.get 8
                          i32.const 16
                          i32.add
                          local.tee 4
                          i32.const 0
                          i32.store offset=4
                          local.get 4
                          i32.const 0
                          i32.store
                          local.get 0
                          i32.const 1
                          local.get 1
                          i32.shl
                          local.tee 4
                          i32.and
                          i32.eqz
                          if ;; label = @12
                            i32.const 3132
                            local.get 0
                            local.get 4
                            i32.or
                            i32.store
                            local.get 2
                            local.get 8
                            i32.store
                            local.get 8
                            local.get 2
                            i32.store offset=24
                            local.get 8
                            local.get 8
                            i32.store offset=12
                            local.get 8
                            local.get 8
                            i32.store offset=8
                            br 2 (;@10;)
                          end
                          local.get 3
                          i32.const 0
                          i32.const 25
                          local.get 1
                          i32.const 1
                          i32.shr_u
                          i32.sub
                          local.get 1
                          i32.const 31
                          i32.eq
                          select
                          i32.shl
                          local.set 1
                          local.get 2
                          i32.load
                          local.set 0
                          block ;; label = @12
                            loop ;; label = @13
                              local.get 0
                              i32.load offset=4
                              i32.const -8
                              i32.and
                              local.get 3
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 1
                              i32.const 1
                              i32.shl
                              local.set 2
                              local.get 0
                              i32.const 16
                              i32.add
                              local.get 1
                              i32.const 31
                              i32.shr_u
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 1
                              i32.load
                              local.tee 4
                              if ;; label = @14
                                local.get 2
                                local.set 1
                                local.get 4
                                local.set 0
                                br 1 (;@13;)
                              end
                            end
                            local.get 1
                            local.get 8
                            i32.store
                            local.get 8
                            local.get 0
                            i32.store offset=24
                            local.get 8
                            local.get 8
                            i32.store offset=12
                            local.get 8
                            local.get 8
                            i32.store offset=8
                            br 2 (;@10;)
                          end
                          local.get 0
                          i32.const 8
                          i32.add
                          local.tee 1
                          i32.load
                          local.tee 3
                          local.get 8
                          i32.store offset=12
                          local.get 1
                          local.get 8
                          i32.store
                          local.get 8
                          local.get 3
                          i32.store offset=8
                          local.get 8
                          local.get 0
                          i32.store offset=12
                          local.get 8
                          i32.const 0
                          i32.store offset=24
                        end
                      end
                      local.get 10
                      global.set 6
                      local.get 5
                      i32.const 8
                      i32.add
                      return
                    else
                      local.get 2
                      local.set 0
                    end
                  else
                    local.get 2
                    local.set 0
                  end
                else
                  local.get 2
                  local.set 0
                end
              end
            end
          end
          i32.const 3136
          i32.load
          local.tee 2
          local.get 0
          i32.ge_u
          if ;; label = @4
            i32.const 3148
            i32.load
            local.set 1
            local.get 2
            local.get 0
            i32.sub
            local.tee 3
            i32.const 15
            i32.gt_u
            if ;; label = @5
              i32.const 3148
              local.get 1
              local.get 0
              i32.add
              local.tee 2
              i32.store
              i32.const 3136
              local.get 3
              i32.store
              local.get 2
              local.get 3
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 2
              local.get 3
              i32.add
              local.get 3
              i32.store
              local.get 1
              local.get 0
              i32.const 3
              i32.or
              i32.store offset=4
            else
              i32.const 3136
              i32.const 0
              i32.store
              i32.const 3148
              i32.const 0
              i32.store
              local.get 1
              local.get 2
              i32.const 3
              i32.or
              i32.store offset=4
              local.get 1
              local.get 2
              i32.add
              i32.const 4
              i32.add
              local.tee 0
              local.get 0
              i32.load
              i32.const 1
              i32.or
              i32.store
            end
            br 3 (;@1;)
          end
          i32.const 3140
          i32.load
          local.tee 3
          local.get 0
          i32.gt_u
          if ;; label = @4
            i32.const 3140
            local.get 3
            local.get 0
            i32.sub
            local.tee 3
            i32.store
            br 2 (;@2;)
          end
          i32.const 3600
          i32.load
          if (result i32) ;; label = @4
            i32.const 3608
            i32.load
          else
            i32.const 3608
            i32.const 4096
            i32.store
            i32.const 3604
            i32.const 4096
            i32.store
            i32.const 3612
            i32.const -1
            i32.store
            i32.const 3616
            i32.const -1
            i32.store
            i32.const 3620
            i32.const 0
            i32.store
            i32.const 3572
            i32.const 0
            i32.store
            local.get 8
            local.get 8
            i32.const -16
            i32.and
            i32.const 1431655768
            i32.xor
            local.tee 1
            i32.store
            i32.const 3600
            local.get 1
            i32.store
            i32.const 4096
          end
          local.tee 1
          local.get 0
          i32.const 47
          i32.add
          local.tee 5
          i32.add
          local.tee 6
          i32.const 0
          local.get 1
          i32.sub
          local.tee 7
          i32.and
          local.tee 4
          local.get 0
          i32.le_u
          br_if 0 (;@3;)
          i32.const 3568
          i32.load
          local.tee 1
          if ;; label = @4
            i32.const 3560
            i32.load
            local.tee 2
            local.get 4
            i32.add
            local.tee 8
            local.get 2
            i32.le_u
            local.get 8
            local.get 1
            i32.gt_u
            i32.or
            br_if 1 (;@3;)
          end
          local.get 0
          i32.const 48
          i32.add
          local.set 8
          block ;; label = @4
            block ;; label = @5
              i32.const 3572
              i32.load
              i32.const 4
              i32.and
              if ;; label = @6
                i32.const 0
                local.set 3
              else
                block ;; label = @7
                  block ;; label = @8
                    block ;; label = @9
                      i32.const 3152
                      i32.load
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 3576
                      local.set 2
                      loop ;; label = @10
                        block ;; label = @11
                          local.get 2
                          i32.load
                          local.tee 9
                          local.get 1
                          i32.le_u
                          if ;; label = @12
                            local.get 9
                            local.get 2
                            i32.const 4
                            i32.add
                            local.tee 9
                            i32.load
                            i32.add
                            local.get 1
                            i32.gt_u
                            br_if 1 (;@11;)
                          end
                          local.get 2
                          i32.load offset=8
                          local.tee 2
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                      end
                      local.get 6
                      local.get 3
                      i32.sub
                      local.get 7
                      i32.and
                      local.tee 3
                      i32.const 2147483647
                      i32.lt_u
                      if ;; label = @10
                        local.get 3
                        call 64
                        local.tee 1
                        local.get 2
                        i32.load
                        local.get 9
                        i32.load
                        i32.add
                        i32.eq
                        if ;; label = @11
                          local.get 1
                          i32.const -1
                          i32.ne
                          br_if 6 (;@5;)
                        else
                          br 3 (;@8;)
                        end
                      else
                        i32.const 0
                        local.set 3
                      end
                      br 2 (;@7;)
                    end
                    i32.const 0
                    call 64
                    local.tee 1
                    i32.const -1
                    i32.eq
                    if ;; label = @9
                      i32.const 0
                      local.set 3
                    else
                      i32.const 3604
                      i32.load
                      local.tee 2
                      i32.const -1
                      i32.add
                      local.tee 6
                      local.get 1
                      local.tee 3
                      i32.add
                      i32.const 0
                      local.get 2
                      i32.sub
                      i32.and
                      local.get 3
                      i32.sub
                      i32.const 0
                      local.get 6
                      local.get 3
                      i32.and
                      select
                      local.get 4
                      i32.add
                      local.tee 3
                      i32.const 3560
                      i32.load
                      local.tee 6
                      i32.add
                      local.set 2
                      local.get 3
                      local.get 0
                      i32.gt_u
                      local.get 3
                      i32.const 2147483647
                      i32.lt_u
                      i32.and
                      if ;; label = @10
                        i32.const 3568
                        i32.load
                        local.tee 7
                        if ;; label = @11
                          local.get 2
                          local.get 6
                          i32.le_u
                          local.get 2
                          local.get 7
                          i32.gt_u
                          i32.or
                          if ;; label = @12
                            i32.const 0
                            local.set 3
                            br 5 (;@7;)
                          end
                        end
                        local.get 3
                        call 64
                        local.tee 2
                        local.get 1
                        i32.eq
                        br_if 5 (;@5;)
                        local.get 2
                        local.set 1
                        br 2 (;@8;)
                      else
                        i32.const 0
                        local.set 3
                      end
                    end
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 3
                  i32.gt_u
                  local.get 3
                  i32.const 2147483647
                  i32.lt_u
                  local.get 1
                  i32.const -1
                  i32.ne
                  i32.and
                  i32.and
                  i32.eqz
                  if ;; label = @8
                    local.get 1
                    i32.const -1
                    i32.eq
                    if ;; label = @9
                      i32.const 0
                      local.set 3
                      br 2 (;@7;)
                    else
                      br 4 (;@5;)
                    end
                    unreachable
                  end
                  local.get 5
                  local.get 3
                  i32.sub
                  i32.const 3608
                  i32.load
                  local.tee 2
                  i32.add
                  i32.const 0
                  local.get 2
                  i32.sub
                  i32.and
                  local.tee 2
                  i32.const 2147483647
                  i32.ge_u
                  br_if 2 (;@5;)
                  i32.const 0
                  local.get 3
                  i32.sub
                  local.set 5
                  local.get 2
                  call 64
                  i32.const -1
                  i32.eq
                  if ;; label = @8
                    local.get 5
                    call 64
                    drop
                    i32.const 0
                    local.set 3
                  else
                    local.get 2
                    local.get 3
                    i32.add
                    local.set 3
                    br 3 (;@5;)
                  end
                end
                i32.const 3572
                i32.const 3572
                i32.load
                i32.const 4
                i32.or
                i32.store
              end
              local.get 4
              i32.const 2147483647
              i32.lt_u
              if ;; label = @6
                local.get 4
                call 64
                local.set 1
                i32.const 0
                call 64
                local.tee 2
                local.get 1
                i32.sub
                local.tee 5
                local.get 0
                i32.const 40
                i32.add
                i32.gt_u
                local.set 4
                local.get 5
                local.get 3
                local.get 4
                select
                local.set 3
                local.get 1
                i32.const -1
                i32.eq
                local.get 4
                i32.const 1
                i32.xor
                i32.or
                local.get 1
                local.get 2
                i32.lt_u
                local.get 1
                i32.const -1
                i32.ne
                local.get 2
                i32.const -1
                i32.ne
                i32.and
                i32.and
                i32.const 1
                i32.xor
                i32.or
                i32.eqz
                br_if 1 (;@5;)
              end
              br 1 (;@4;)
            end
            i32.const 3560
            i32.const 3560
            i32.load
            local.get 3
            i32.add
            local.tee 2
            i32.store
            local.get 2
            i32.const 3564
            i32.load
            i32.gt_u
            if ;; label = @5
              i32.const 3564
              local.get 2
              i32.store
            end
            block ;; label = @5
              i32.const 3152
              i32.load
              local.tee 6
              if ;; label = @6
                i32.const 3576
                local.set 2
                block ;; label = @7
                  block ;; label = @8
                    loop ;; label = @9
                      local.get 1
                      local.get 2
                      i32.load
                      local.tee 4
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 5
                      i32.load
                      local.tee 7
                      i32.add
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 2
                      i32.load offset=8
                      local.tee 2
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.load offset=12
                  i32.const 8
                  i32.and
                  i32.eqz
                  if ;; label = @8
                    local.get 6
                    local.get 1
                    i32.lt_u
                    local.get 6
                    local.get 4
                    i32.ge_u
                    i32.and
                    if ;; label = @9
                      local.get 5
                      local.get 7
                      local.get 3
                      i32.add
                      i32.store
                      local.get 6
                      i32.const 0
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 1
                      i32.sub
                      i32.const 7
                      i32.and
                      i32.const 0
                      local.get 1
                      i32.const 7
                      i32.and
                      select
                      local.tee 2
                      i32.add
                      local.set 1
                      i32.const 3140
                      i32.load
                      local.get 3
                      local.get 2
                      i32.sub
                      i32.add
                      local.set 3
                      i32.const 3152
                      local.get 1
                      i32.store
                      i32.const 3140
                      local.get 3
                      i32.store
                      local.get 1
                      local.get 3
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 1
                      local.get 3
                      i32.add
                      i32.const 40
                      i32.store offset=4
                      i32.const 3156
                      i32.const 3616
                      i32.load
                      i32.store
                      br 4 (;@5;)
                    end
                  end
                end
                local.get 1
                i32.const 3144
                i32.load
                i32.lt_u
                if ;; label = @7
                  i32.const 3144
                  local.get 1
                  i32.store
                end
                local.get 1
                local.get 3
                i32.add
                local.set 4
                i32.const 3576
                local.set 2
                block ;; label = @7
                  block ;; label = @8
                    loop ;; label = @9
                      local.get 2
                      i32.load
                      local.get 4
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 2
                      i32.load offset=8
                      local.tee 2
                      br_if 0 (;@9;)
                    end
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.load offset=12
                  i32.const 8
                  i32.and
                  i32.eqz
                  if ;; label = @8
                    local.get 2
                    local.get 1
                    i32.store
                    local.get 2
                    i32.const 4
                    i32.add
                    local.tee 2
                    local.get 2
                    i32.load
                    local.get 3
                    i32.add
                    i32.store
                    local.get 1
                    i32.const 0
                    local.get 1
                    i32.const 8
                    i32.add
                    local.tee 1
                    i32.sub
                    i32.const 7
                    i32.and
                    i32.const 0
                    local.get 1
                    i32.const 7
                    i32.and
                    select
                    i32.add
                    local.tee 8
                    local.get 0
                    i32.add
                    local.set 7
                    local.get 4
                    i32.const 0
                    local.get 4
                    i32.const 8
                    i32.add
                    local.tee 1
                    i32.sub
                    i32.const 7
                    i32.and
                    i32.const 0
                    local.get 1
                    i32.const 7
                    i32.and
                    select
                    i32.add
                    local.tee 4
                    local.get 8
                    i32.sub
                    local.get 0
                    i32.sub
                    local.set 5
                    local.get 8
                    local.get 0
                    i32.const 3
                    i32.or
                    i32.store offset=4
                    block ;; label = @9
                      local.get 4
                      local.get 6
                      i32.eq
                      if ;; label = @10
                        i32.const 3140
                        i32.const 3140
                        i32.load
                        local.get 5
                        i32.add
                        local.tee 0
                        i32.store
                        i32.const 3152
                        local.get 7
                        i32.store
                        local.get 7
                        local.get 0
                        i32.const 1
                        i32.or
                        i32.store offset=4
                      else
                        local.get 4
                        i32.const 3148
                        i32.load
                        i32.eq
                        if ;; label = @11
                          i32.const 3136
                          i32.const 3136
                          i32.load
                          local.get 5
                          i32.add
                          local.tee 0
                          i32.store
                          i32.const 3148
                          local.get 7
                          i32.store
                          local.get 7
                          local.get 0
                          i32.const 1
                          i32.or
                          i32.store offset=4
                          local.get 7
                          local.get 0
                          i32.add
                          local.get 0
                          i32.store
                          br 2 (;@9;)
                        end
                        local.get 4
                        i32.load offset=4
                        local.tee 0
                        i32.const 3
                        i32.and
                        i32.const 1
                        i32.eq
                        if (result i32) ;; label = @11
                          local.get 0
                          i32.const -8
                          i32.and
                          local.set 9
                          local.get 0
                          i32.const 3
                          i32.shr_u
                          local.set 3
                          block ;; label = @12
                            local.get 0
                            i32.const 256
                            i32.lt_u
                            if ;; label = @13
                              local.get 4
                              i32.load offset=12
                              local.tee 0
                              local.get 4
                              i32.load offset=8
                              local.tee 1
                              i32.eq
                              if ;; label = @14
                                i32.const 3128
                                i32.const 3128
                                i32.load
                                i32.const 1
                                local.get 3
                                i32.shl
                                i32.const -1
                                i32.xor
                                i32.and
                                i32.store
                              else
                                local.get 1
                                local.get 0
                                i32.store offset=12
                                local.get 0
                                local.get 1
                                i32.store offset=8
                              end
                            else
                              local.get 4
                              i32.load offset=24
                              local.set 6
                              block ;; label = @14
                                local.get 4
                                i32.load offset=12
                                local.tee 0
                                local.get 4
                                i32.eq
                                if ;; label = @15
                                  local.get 4
                                  i32.const 16
                                  i32.add
                                  local.tee 1
                                  i32.const 4
                                  i32.add
                                  local.tee 3
                                  i32.load
                                  local.tee 0
                                  if ;; label = @16
                                    local.get 3
                                    local.set 1
                                  else
                                    local.get 1
                                    i32.load
                                    local.tee 0
                                    i32.eqz
                                    if ;; label = @17
                                      i32.const 0
                                      local.set 0
                                      br 3 (;@14;)
                                    end
                                  end
                                  loop ;; label = @16
                                    local.get 0
                                    i32.const 20
                                    i32.add
                                    local.tee 3
                                    i32.load
                                    local.tee 2
                                    if ;; label = @17
                                      local.get 2
                                      local.set 0
                                      local.get 3
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 0
                                    i32.const 16
                                    i32.add
                                    local.tee 3
                                    i32.load
                                    local.tee 2
                                    if ;; label = @17
                                      local.get 2
                                      local.set 0
                                      local.get 3
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                  end
                                  local.get 1
                                  i32.const 0
                                  i32.store
                                else
                                  local.get 4
                                  i32.load offset=8
                                  local.tee 1
                                  local.get 0
                                  i32.store offset=12
                                  local.get 0
                                  local.get 1
                                  i32.store offset=8
                                end
                              end
                              local.get 6
                              i32.eqz
                              br_if 1 (;@12;)
                              block ;; label = @14
                                local.get 4
                                local.get 4
                                i32.load offset=28
                                local.tee 1
                                i32.const 2
                                i32.shl
                                i32.const 3432
                                i32.add
                                local.tee 3
                                i32.load
                                i32.eq
                                if ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.store
                                  local.get 0
                                  br_if 1 (;@14;)
                                  i32.const 3132
                                  i32.const 3132
                                  i32.load
                                  i32.const 1
                                  local.get 1
                                  i32.shl
                                  i32.const -1
                                  i32.xor
                                  i32.and
                                  i32.store
                                  br 3 (;@12;)
                                else
                                  local.get 6
                                  i32.const 16
                                  i32.add
                                  local.get 6
                                  i32.load offset=16
                                  local.get 4
                                  i32.ne
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  local.get 0
                                  i32.store
                                  local.get 0
                                  i32.eqz
                                  br_if 3 (;@12;)
                                end
                              end
                              local.get 0
                              local.get 6
                              i32.store offset=24
                              local.get 4
                              i32.const 16
                              i32.add
                              local.tee 3
                              i32.load
                              local.tee 1
                              if ;; label = @14
                                local.get 0
                                local.get 1
                                i32.store offset=16
                                local.get 1
                                local.get 0
                                i32.store offset=24
                              end
                              local.get 3
                              i32.load offset=4
                              local.tee 1
                              i32.eqz
                              br_if 1 (;@12;)
                              local.get 0
                              local.get 1
                              i32.store offset=20
                              local.get 1
                              local.get 0
                              i32.store offset=24
                            end
                          end
                          local.get 4
                          local.get 9
                          i32.add
                          local.set 0
                          local.get 9
                          local.get 5
                          i32.add
                        else
                          local.get 4
                          local.set 0
                          local.get 5
                        end
                        local.set 4
                        local.get 0
                        i32.const 4
                        i32.add
                        local.tee 0
                        local.get 0
                        i32.load
                        i32.const -2
                        i32.and
                        i32.store
                        local.get 7
                        local.get 4
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get 7
                        local.get 4
                        i32.add
                        local.get 4
                        i32.store
                        local.get 4
                        i32.const 3
                        i32.shr_u
                        local.set 1
                        local.get 4
                        i32.const 256
                        i32.lt_u
                        if ;; label = @11
                          local.get 1
                          i32.const 3
                          i32.shl
                          i32.const 3168
                          i32.add
                          local.set 0
                          i32.const 3128
                          i32.load
                          local.tee 3
                          i32.const 1
                          local.get 1
                          i32.shl
                          local.tee 1
                          i32.and
                          if (result i32) ;; label = @12
                            local.get 0
                            i32.const 8
                            i32.add
                            local.tee 3
                            i32.load
                          else
                            i32.const 3128
                            local.get 3
                            local.get 1
                            i32.or
                            i32.store
                            local.get 0
                            i32.const 8
                            i32.add
                            local.set 3
                            local.get 0
                          end
                          local.set 1
                          local.get 3
                          local.get 7
                          i32.store
                          local.get 1
                          local.get 7
                          i32.store offset=12
                          local.get 7
                          local.get 1
                          i32.store offset=8
                          local.get 7
                          local.get 0
                          i32.store offset=12
                          br 2 (;@9;)
                        end
                        block (result i32) ;; label = @11
                          local.get 4
                          i32.const 8
                          i32.shr_u
                          local.tee 0
                          if (result i32) ;; label = @12
                            i32.const 31
                            local.get 4
                            i32.const 16777215
                            i32.gt_u
                            br_if 1 (;@11;)
                            drop
                            local.get 4
                            i32.const 14
                            local.get 0
                            local.get 0
                            i32.const 1048320
                            i32.add
                            i32.const 16
                            i32.shr_u
                            i32.const 8
                            i32.and
                            local.tee 0
                            i32.shl
                            local.tee 1
                            i32.const 520192
                            i32.add
                            i32.const 16
                            i32.shr_u
                            i32.const 4
                            i32.and
                            local.tee 3
                            local.get 0
                            i32.or
                            local.get 1
                            local.get 3
                            i32.shl
                            local.tee 0
                            i32.const 245760
                            i32.add
                            i32.const 16
                            i32.shr_u
                            i32.const 2
                            i32.and
                            local.tee 1
                            i32.or
                            i32.sub
                            local.get 0
                            local.get 1
                            i32.shl
                            i32.const 15
                            i32.shr_u
                            i32.add
                            local.tee 0
                            i32.const 7
                            i32.add
                            i32.shr_u
                            i32.const 1
                            i32.and
                            local.get 0
                            i32.const 1
                            i32.shl
                            i32.or
                          else
                            i32.const 0
                          end
                        end
                        local.tee 0
                        i32.const 2
                        i32.shl
                        i32.const 3432
                        i32.add
                        local.set 3
                        local.get 7
                        local.get 0
                        i32.store offset=28
                        local.get 7
                        i32.const 16
                        i32.add
                        local.tee 1
                        i32.const 0
                        i32.store offset=4
                        local.get 1
                        i32.const 0
                        i32.store
                        i32.const 3132
                        i32.load
                        local.tee 1
                        i32.const 1
                        local.get 0
                        i32.shl
                        local.tee 2
                        i32.and
                        i32.eqz
                        if ;; label = @11
                          i32.const 3132
                          local.get 1
                          local.get 2
                          i32.or
                          i32.store
                          local.get 3
                          local.get 7
                          i32.store
                          local.get 7
                          local.get 3
                          i32.store offset=24
                          local.get 7
                          local.get 7
                          i32.store offset=12
                          local.get 7
                          local.get 7
                          i32.store offset=8
                          br 2 (;@9;)
                        end
                        local.get 4
                        i32.const 0
                        i32.const 25
                        local.get 0
                        i32.const 1
                        i32.shr_u
                        i32.sub
                        local.get 0
                        i32.const 31
                        i32.eq
                        select
                        i32.shl
                        local.set 1
                        local.get 3
                        i32.load
                        local.set 0
                        block ;; label = @11
                          loop ;; label = @12
                            local.get 0
                            i32.load offset=4
                            i32.const -8
                            i32.and
                            local.get 4
                            i32.eq
                            br_if 1 (;@11;)
                            local.get 1
                            i32.const 1
                            i32.shl
                            local.set 3
                            local.get 0
                            i32.const 16
                            i32.add
                            local.get 1
                            i32.const 31
                            i32.shr_u
                            i32.const 2
                            i32.shl
                            i32.add
                            local.tee 1
                            i32.load
                            local.tee 2
                            if ;; label = @13
                              local.get 3
                              local.set 1
                              local.get 2
                              local.set 0
                              br 1 (;@12;)
                            end
                          end
                          local.get 1
                          local.get 7
                          i32.store
                          local.get 7
                          local.get 0
                          i32.store offset=24
                          local.get 7
                          local.get 7
                          i32.store offset=12
                          local.get 7
                          local.get 7
                          i32.store offset=8
                          br 2 (;@9;)
                        end
                        local.get 0
                        i32.const 8
                        i32.add
                        local.tee 1
                        i32.load
                        local.tee 3
                        local.get 7
                        i32.store offset=12
                        local.get 1
                        local.get 7
                        i32.store
                        local.get 7
                        local.get 3
                        i32.store offset=8
                        local.get 7
                        local.get 0
                        i32.store offset=12
                        local.get 7
                        i32.const 0
                        i32.store offset=24
                      end
                    end
                    local.get 10
                    global.set 6
                    local.get 8
                    i32.const 8
                    i32.add
                    return
                  end
                end
                i32.const 3576
                local.set 2
                loop ;; label = @7
                  block ;; label = @8
                    local.get 2
                    i32.load
                    local.tee 4
                    local.get 6
                    i32.le_u
                    if ;; label = @9
                      local.get 4
                      local.get 2
                      i32.load offset=4
                      i32.add
                      local.tee 5
                      local.get 6
                      i32.gt_u
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.load offset=8
                    local.set 2
                    br 1 (;@7;)
                  end
                end
                local.get 5
                i32.const -47
                i32.add
                local.tee 4
                i32.const 8
                i32.add
                local.set 2
                local.get 6
                local.get 4
                i32.const 0
                local.get 2
                i32.sub
                i32.const 7
                i32.and
                i32.const 0
                local.get 2
                i32.const 7
                i32.and
                select
                i32.add
                local.tee 2
                local.get 2
                local.get 6
                i32.const 16
                i32.add
                local.tee 9
                i32.lt_u
                select
                local.tee 2
                i32.const 8
                i32.add
                local.set 4
                i32.const 3152
                local.get 1
                i32.const 0
                local.get 1
                i32.const 8
                i32.add
                local.tee 7
                i32.sub
                i32.const 7
                i32.and
                i32.const 0
                local.get 7
                i32.const 7
                i32.and
                select
                local.tee 8
                i32.add
                local.tee 7
                i32.store
                i32.const 3140
                local.get 3
                i32.const -40
                i32.add
                local.get 8
                i32.sub
                local.tee 8
                i32.store
                local.get 7
                local.get 8
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 7
                local.get 8
                i32.add
                i32.const 40
                i32.store offset=4
                i32.const 3156
                i32.const 3616
                i32.load
                i32.store
                local.get 2
                i32.const 4
                i32.add
                local.tee 7
                i32.const 27
                i32.store
                local.get 4
                i32.const 3576
                i64.load align=4
                i64.store align=4
                local.get 4
                i32.const 3584
                i64.load align=4
                i64.store offset=8 align=4
                i32.const 3576
                local.get 1
                i32.store
                i32.const 3580
                local.get 3
                i32.store
                i32.const 3588
                i32.const 0
                i32.store
                i32.const 3584
                local.get 4
                i32.store
                local.get 2
                i32.const 24
                i32.add
                local.set 1
                loop ;; label = @7
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 3
                  i32.const 7
                  i32.store
                  local.get 1
                  i32.const 8
                  i32.add
                  local.get 5
                  i32.lt_u
                  if ;; label = @8
                    local.get 3
                    local.set 1
                    br 1 (;@7;)
                  end
                end
                local.get 2
                local.get 6
                i32.ne
                if ;; label = @7
                  local.get 7
                  local.get 7
                  i32.load
                  i32.const -2
                  i32.and
                  i32.store
                  local.get 6
                  local.get 2
                  local.get 6
                  i32.sub
                  local.tee 5
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 2
                  local.get 5
                  i32.store
                  local.get 5
                  i32.const 3
                  i32.shr_u
                  local.set 3
                  local.get 5
                  i32.const 256
                  i32.lt_u
                  if ;; label = @8
                    local.get 3
                    i32.const 3
                    i32.shl
                    i32.const 3168
                    i32.add
                    local.set 1
                    i32.const 3128
                    i32.load
                    local.tee 2
                    i32.const 1
                    local.get 3
                    i32.shl
                    local.tee 3
                    i32.and
                    if (result i32) ;; label = @9
                      local.get 1
                      i32.const 8
                      i32.add
                      local.tee 2
                      i32.load
                    else
                      i32.const 3128
                      local.get 2
                      local.get 3
                      i32.or
                      i32.store
                      local.get 1
                      i32.const 8
                      i32.add
                      local.set 2
                      local.get 1
                    end
                    local.set 3
                    local.get 2
                    local.get 6
                    i32.store
                    local.get 3
                    local.get 6
                    i32.store offset=12
                    local.get 6
                    local.get 3
                    i32.store offset=8
                    local.get 6
                    local.get 1
                    i32.store offset=12
                    br 3 (;@5;)
                  end
                  local.get 5
                  i32.const 8
                  i32.shr_u
                  local.tee 1
                  if (result i32) ;; label = @8
                    local.get 5
                    i32.const 16777215
                    i32.gt_u
                    if (result i32) ;; label = @9
                      i32.const 31
                    else
                      local.get 5
                      i32.const 14
                      local.get 1
                      local.get 1
                      i32.const 1048320
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 8
                      i32.and
                      local.tee 1
                      i32.shl
                      local.tee 3
                      i32.const 520192
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 4
                      i32.and
                      local.tee 2
                      local.get 1
                      i32.or
                      local.get 3
                      local.get 2
                      i32.shl
                      local.tee 1
                      i32.const 245760
                      i32.add
                      i32.const 16
                      i32.shr_u
                      i32.const 2
                      i32.and
                      local.tee 3
                      i32.or
                      i32.sub
                      local.get 1
                      local.get 3
                      i32.shl
                      i32.const 15
                      i32.shr_u
                      i32.add
                      local.tee 1
                      i32.const 7
                      i32.add
                      i32.shr_u
                      i32.const 1
                      i32.and
                      local.get 1
                      i32.const 1
                      i32.shl
                      i32.or
                    end
                  else
                    i32.const 0
                  end
                  local.tee 1
                  i32.const 2
                  i32.shl
                  i32.const 3432
                  i32.add
                  local.set 2
                  local.get 6
                  local.get 1
                  i32.store offset=28
                  local.get 6
                  i32.const 0
                  i32.store offset=20
                  local.get 9
                  i32.const 0
                  i32.store
                  i32.const 3132
                  i32.load
                  local.tee 3
                  i32.const 1
                  local.get 1
                  i32.shl
                  local.tee 4
                  i32.and
                  i32.eqz
                  if ;; label = @8
                    i32.const 3132
                    local.get 3
                    local.get 4
                    i32.or
                    i32.store
                    local.get 2
                    local.get 6
                    i32.store
                    local.get 6
                    local.get 2
                    i32.store offset=24
                    local.get 6
                    local.get 6
                    i32.store offset=12
                    local.get 6
                    local.get 6
                    i32.store offset=8
                    br 3 (;@5;)
                  end
                  local.get 5
                  i32.const 0
                  i32.const 25
                  local.get 1
                  i32.const 1
                  i32.shr_u
                  i32.sub
                  local.get 1
                  i32.const 31
                  i32.eq
                  select
                  i32.shl
                  local.set 3
                  local.get 2
                  i32.load
                  local.set 1
                  block ;; label = @8
                    loop ;; label = @9
                      local.get 1
                      i32.load offset=4
                      i32.const -8
                      i32.and
                      local.get 5
                      i32.eq
                      br_if 1 (;@8;)
                      local.get 3
                      i32.const 1
                      i32.shl
                      local.set 2
                      local.get 1
                      i32.const 16
                      i32.add
                      local.get 3
                      i32.const 31
                      i32.shr_u
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 3
                      i32.load
                      local.tee 4
                      if ;; label = @10
                        local.get 2
                        local.set 3
                        local.get 4
                        local.set 1
                        br 1 (;@9;)
                      end
                    end
                    local.get 3
                    local.get 6
                    i32.store
                    local.get 6
                    local.get 1
                    i32.store offset=24
                    local.get 6
                    local.get 6
                    i32.store offset=12
                    local.get 6
                    local.get 6
                    i32.store offset=8
                    br 3 (;@5;)
                  end
                  local.get 1
                  i32.const 8
                  i32.add
                  local.tee 3
                  i32.load
                  local.tee 2
                  local.get 6
                  i32.store offset=12
                  local.get 3
                  local.get 6
                  i32.store
                  local.get 6
                  local.get 2
                  i32.store offset=8
                  local.get 6
                  local.get 1
                  i32.store offset=12
                  local.get 6
                  i32.const 0
                  i32.store offset=24
                end
              else
                i32.const 3144
                i32.load
                local.tee 2
                i32.eqz
                local.get 1
                local.get 2
                i32.lt_u
                i32.or
                if ;; label = @7
                  i32.const 3144
                  local.get 1
                  i32.store
                end
                i32.const 3576
                local.get 1
                i32.store
                i32.const 3580
                local.get 3
                i32.store
                i32.const 3588
                i32.const 0
                i32.store
                i32.const 3164
                i32.const 3600
                i32.load
                i32.store
                i32.const 3160
                i32.const -1
                i32.store
                i32.const 0
                local.set 2
                loop ;; label = @7
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.const 3168
                  i32.add
                  local.tee 4
                  local.get 4
                  i32.store offset=12
                  local.get 4
                  local.get 4
                  i32.store offset=8
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  i32.const 32
                  i32.ne
                  br_if 0 (;@7;)
                end
                i32.const 3152
                local.get 1
                i32.const 0
                local.get 1
                i32.const 8
                i32.add
                local.tee 1
                i32.sub
                i32.const 7
                i32.and
                i32.const 0
                local.get 1
                i32.const 7
                i32.and
                select
                local.tee 2
                i32.add
                local.tee 1
                i32.store
                i32.const 3140
                local.get 3
                i32.const -40
                i32.add
                local.get 2
                i32.sub
                local.tee 3
                i32.store
                local.get 1
                local.get 3
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 1
                local.get 3
                i32.add
                i32.const 40
                i32.store offset=4
                i32.const 3156
                i32.const 3616
                i32.load
                i32.store
              end
            end
            i32.const 3140
            i32.load
            local.tee 1
            local.get 0
            i32.gt_u
            if ;; label = @5
              i32.const 3140
              local.get 1
              local.get 0
              i32.sub
              local.tee 3
              i32.store
              br 3 (;@2;)
            end
          end
          i32.const 1920
          i32.const 12
          i32.store
          local.get 10
          global.set 6
          i32.const 0
          return
        end
        local.get 10
        global.set 6
        i32.const 0
        return
      end
      i32.const 3152
      i32.const 3152
      i32.load
      local.tee 1
      local.get 0
      i32.add
      local.tee 2
      i32.store
      local.get 2
      local.get 3
      i32.const 1
      i32.or
      i32.store offset=4
      local.get 1
      local.get 0
      i32.const 3
      i32.or
      i32.store offset=4
    end
    local.get 10
    global.set 6
    local.get 1
    i32.const 8
    i32.add
  )
  (func (;59;) (type 3) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block ;; label = @1
      local.get 0
      i32.eqz
      if ;; label = @2
        return
      end
      i32.const 3144
      i32.load
      local.set 4
      local.get 0
      i32.const -8
      i32.add
      local.tee 1
      local.get 0
      i32.const -4
      i32.add
      i32.load
      local.tee 0
      i32.const -8
      i32.and
      local.tee 3
      i32.add
      local.set 5
      block (result i32) ;; label = @2
        local.get 0
        i32.const 1
        i32.and
        if (result i32) ;; label = @3
          local.get 1
          local.set 0
          local.get 1
        else
          local.get 1
          i32.load
          local.set 2
          local.get 0
          i32.const 3
          i32.and
          i32.eqz
          if ;; label = @4
            return
          end
          local.get 1
          i32.const 0
          local.get 2
          i32.sub
          i32.add
          local.tee 0
          local.get 4
          i32.lt_u
          if ;; label = @4
            return
          end
          local.get 2
          local.get 3
          i32.add
          local.set 3
          local.get 0
          i32.const 3148
          i32.load
          i32.eq
          if ;; label = @4
            local.get 0
            local.get 5
            i32.const 4
            i32.add
            local.tee 2
            i32.load
            local.tee 1
            i32.const 3
            i32.and
            i32.const 3
            i32.ne
            br_if 2 (;@2;)
            drop
            i32.const 3136
            local.get 3
            i32.store
            local.get 2
            local.get 1
            i32.const -2
            i32.and
            i32.store
            local.get 0
            local.get 3
            i32.const 1
            i32.or
            i32.store offset=4
            br 3 (;@1;)
          end
          local.get 2
          i32.const 3
          i32.shr_u
          local.set 4
          local.get 2
          i32.const 256
          i32.lt_u
          if ;; label = @4
            local.get 0
            i32.load offset=12
            local.tee 2
            local.get 0
            i32.load offset=8
            local.tee 1
            i32.eq
            if ;; label = @5
              i32.const 3128
              i32.const 3128
              i32.load
              i32.const 1
              local.get 4
              i32.shl
              i32.const -1
              i32.xor
              i32.and
              i32.store
            else
              local.get 1
              local.get 2
              i32.store offset=12
              local.get 2
              local.get 1
              i32.store offset=8
            end
            local.get 0
            br 2 (;@2;)
          end
          local.get 0
          i32.load offset=24
          local.set 7
          block ;; label = @4
            local.get 0
            i32.load offset=12
            local.tee 2
            local.get 0
            i32.eq
            if ;; label = @5
              local.get 0
              i32.const 16
              i32.add
              local.tee 1
              i32.const 4
              i32.add
              local.tee 4
              i32.load
              local.tee 2
              if ;; label = @6
                local.get 4
                local.set 1
              else
                local.get 1
                i32.load
                local.tee 2
                i32.eqz
                if ;; label = @7
                  i32.const 0
                  local.set 2
                  br 3 (;@4;)
                end
              end
              loop ;; label = @6
                local.get 2
                i32.const 20
                i32.add
                local.tee 4
                i32.load
                local.tee 6
                if ;; label = @7
                  local.get 6
                  local.set 2
                  local.get 4
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 2
                i32.const 16
                i32.add
                local.tee 4
                i32.load
                local.tee 6
                if ;; label = @7
                  local.get 6
                  local.set 2
                  local.get 4
                  local.set 1
                  br 1 (;@6;)
                end
              end
              local.get 1
              i32.const 0
              i32.store
            else
              local.get 0
              i32.load offset=8
              local.tee 1
              local.get 2
              i32.store offset=12
              local.get 2
              local.get 1
              i32.store offset=8
            end
          end
          local.get 7
          if (result i32) ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=28
            local.tee 1
            i32.const 2
            i32.shl
            i32.const 3432
            i32.add
            local.tee 4
            i32.load
            i32.eq
            if ;; label = @5
              local.get 4
              local.get 2
              i32.store
              local.get 2
              i32.eqz
              if ;; label = @6
                i32.const 3132
                i32.const 3132
                i32.load
                i32.const 1
                local.get 1
                i32.shl
                i32.const -1
                i32.xor
                i32.and
                i32.store
                local.get 0
                br 4 (;@2;)
              end
            else
              local.get 7
              i32.const 16
              i32.add
              local.get 7
              i32.load offset=16
              local.get 0
              i32.ne
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.store
              local.get 0
              local.get 2
              i32.eqz
              br_if 3 (;@2;)
              drop
            end
            local.get 2
            local.get 7
            i32.store offset=24
            local.get 0
            i32.const 16
            i32.add
            local.tee 4
            i32.load
            local.tee 1
            if ;; label = @5
              local.get 2
              local.get 1
              i32.store offset=16
              local.get 1
              local.get 2
              i32.store offset=24
            end
            local.get 4
            i32.load offset=4
            local.tee 1
            if (result i32) ;; label = @5
              local.get 2
              local.get 1
              i32.store offset=20
              local.get 1
              local.get 2
              i32.store offset=24
              local.get 0
            else
              local.get 0
            end
          else
            local.get 0
          end
        end
      end
      local.set 2
      local.get 0
      local.get 5
      i32.ge_u
      if ;; label = @2
        return
      end
      local.get 5
      i32.const 4
      i32.add
      local.tee 4
      i32.load
      local.tee 1
      i32.const 1
      i32.and
      i32.eqz
      if ;; label = @2
        return
      end
      local.get 1
      i32.const 2
      i32.and
      if ;; label = @2
        local.get 4
        local.get 1
        i32.const -2
        i32.and
        i32.store
        local.get 2
        local.get 3
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 0
        local.get 3
        i32.add
        local.get 3
        i32.store
      else
        i32.const 3148
        i32.load
        local.set 4
        local.get 5
        i32.const 3152
        i32.load
        i32.eq
        if ;; label = @3
          i32.const 3140
          i32.const 3140
          i32.load
          local.get 3
          i32.add
          local.tee 0
          i32.store
          i32.const 3152
          local.get 2
          i32.store
          local.get 2
          local.get 0
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 2
          local.get 4
          i32.ne
          if ;; label = @4
            return
          end
          i32.const 3148
          i32.const 0
          i32.store
          i32.const 3136
          i32.const 0
          i32.store
          return
        end
        local.get 5
        local.get 4
        i32.eq
        if ;; label = @3
          i32.const 3136
          i32.const 3136
          i32.load
          local.get 3
          i32.add
          local.tee 3
          i32.store
          i32.const 3148
          local.get 0
          i32.store
          local.get 2
          local.get 3
          i32.const 1
          i32.or
          i32.store offset=4
          br 2 (;@1;)
        end
        local.get 1
        i32.const -8
        i32.and
        local.get 3
        i32.add
        local.set 7
        local.get 1
        i32.const 3
        i32.shr_u
        local.set 4
        block ;; label = @3
          local.get 1
          i32.const 256
          i32.lt_u
          if ;; label = @4
            local.get 5
            i32.load offset=12
            local.tee 3
            local.get 5
            i32.load offset=8
            local.tee 1
            i32.eq
            if ;; label = @5
              i32.const 3128
              i32.const 3128
              i32.load
              i32.const 1
              local.get 4
              i32.shl
              i32.const -1
              i32.xor
              i32.and
              i32.store
            else
              local.get 1
              local.get 3
              i32.store offset=12
              local.get 3
              local.get 1
              i32.store offset=8
            end
          else
            local.get 5
            i32.load offset=24
            local.set 8
            block ;; label = @5
              local.get 5
              i32.load offset=12
              local.tee 3
              local.get 5
              i32.eq
              if ;; label = @6
                local.get 5
                i32.const 16
                i32.add
                local.tee 1
                i32.const 4
                i32.add
                local.tee 4
                i32.load
                local.tee 3
                if ;; label = @7
                  local.get 4
                  local.set 1
                else
                  local.get 1
                  i32.load
                  local.tee 3
                  i32.eqz
                  if ;; label = @8
                    i32.const 0
                    local.set 3
                    br 3 (;@5;)
                  end
                end
                loop ;; label = @7
                  local.get 3
                  i32.const 20
                  i32.add
                  local.tee 4
                  i32.load
                  local.tee 6
                  if ;; label = @8
                    local.get 6
                    local.set 3
                    local.get 4
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 16
                  i32.add
                  local.tee 4
                  i32.load
                  local.tee 6
                  if ;; label = @8
                    local.get 6
                    local.set 3
                    local.get 4
                    local.set 1
                    br 1 (;@7;)
                  end
                end
                local.get 1
                i32.const 0
                i32.store
              else
                local.get 5
                i32.load offset=8
                local.tee 1
                local.get 3
                i32.store offset=12
                local.get 3
                local.get 1
                i32.store offset=8
              end
            end
            local.get 8
            if ;; label = @5
              local.get 5
              local.get 5
              i32.load offset=28
              local.tee 1
              i32.const 2
              i32.shl
              i32.const 3432
              i32.add
              local.tee 4
              i32.load
              i32.eq
              if ;; label = @6
                local.get 4
                local.get 3
                i32.store
                local.get 3
                i32.eqz
                if ;; label = @7
                  i32.const 3132
                  i32.const 3132
                  i32.load
                  i32.const 1
                  local.get 1
                  i32.shl
                  i32.const -1
                  i32.xor
                  i32.and
                  i32.store
                  br 4 (;@3;)
                end
              else
                local.get 8
                i32.const 16
                i32.add
                local.get 8
                i32.load offset=16
                local.get 5
                i32.ne
                i32.const 2
                i32.shl
                i32.add
                local.get 3
                i32.store
                local.get 3
                i32.eqz
                br_if 3 (;@3;)
              end
              local.get 3
              local.get 8
              i32.store offset=24
              local.get 5
              i32.const 16
              i32.add
              local.tee 4
              i32.load
              local.tee 1
              if ;; label = @6
                local.get 3
                local.get 1
                i32.store offset=16
                local.get 1
                local.get 3
                i32.store offset=24
              end
              local.get 4
              i32.load offset=4
              local.tee 1
              if ;; label = @6
                local.get 3
                local.get 1
                i32.store offset=20
                local.get 1
                local.get 3
                i32.store offset=24
              end
            end
          end
        end
        local.get 2
        local.get 7
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 0
        local.get 7
        i32.add
        local.get 7
        i32.store
        local.get 2
        i32.const 3148
        i32.load
        i32.eq
        if ;; label = @3
          i32.const 3136
          local.get 7
          i32.store
          return
        else
          local.get 7
          local.set 3
        end
      end
      local.get 3
      i32.const 3
      i32.shr_u
      local.set 1
      local.get 3
      i32.const 256
      i32.lt_u
      if ;; label = @2
        local.get 1
        i32.const 3
        i32.shl
        i32.const 3168
        i32.add
        local.set 0
        i32.const 3128
        i32.load
        local.tee 3
        i32.const 1
        local.get 1
        i32.shl
        local.tee 1
        i32.and
        if (result i32) ;; label = @3
          local.get 0
          i32.const 8
          i32.add
          local.tee 1
          i32.load
        else
          i32.const 3128
          local.get 3
          local.get 1
          i32.or
          i32.store
          local.get 0
          i32.const 8
          i32.add
          local.set 1
          local.get 0
        end
        local.set 3
        local.get 1
        local.get 2
        i32.store
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 2
        local.get 3
        i32.store offset=8
        local.get 2
        local.get 0
        i32.store offset=12
        return
      end
      local.get 3
      i32.const 8
      i32.shr_u
      local.tee 0
      if (result i32) ;; label = @2
        local.get 3
        i32.const 16777215
        i32.gt_u
        if (result i32) ;; label = @3
          i32.const 31
        else
          local.get 3
          i32.const 14
          local.get 0
          local.get 0
          i32.const 1048320
          i32.add
          i32.const 16
          i32.shr_u
          i32.const 8
          i32.and
          local.tee 0
          i32.shl
          local.tee 1
          i32.const 520192
          i32.add
          i32.const 16
          i32.shr_u
          i32.const 4
          i32.and
          local.tee 4
          local.get 0
          i32.or
          local.get 1
          local.get 4
          i32.shl
          local.tee 0
          i32.const 245760
          i32.add
          i32.const 16
          i32.shr_u
          i32.const 2
          i32.and
          local.tee 1
          i32.or
          i32.sub
          local.get 0
          local.get 1
          i32.shl
          i32.const 15
          i32.shr_u
          i32.add
          local.tee 0
          i32.const 7
          i32.add
          i32.shr_u
          i32.const 1
          i32.and
          local.get 0
          i32.const 1
          i32.shl
          i32.or
        end
      else
        i32.const 0
      end
      local.tee 0
      i32.const 2
      i32.shl
      i32.const 3432
      i32.add
      local.set 4
      local.get 2
      local.get 0
      i32.store offset=28
      local.get 2
      i32.const 0
      i32.store offset=20
      local.get 2
      i32.const 0
      i32.store offset=16
      block ;; label = @2
        i32.const 3132
        i32.load
        local.tee 1
        i32.const 1
        local.get 0
        i32.shl
        local.tee 6
        i32.and
        if ;; label = @3
          local.get 3
          i32.const 0
          i32.const 25
          local.get 0
          i32.const 1
          i32.shr_u
          i32.sub
          local.get 0
          i32.const 31
          i32.eq
          select
          i32.shl
          local.set 1
          local.get 4
          i32.load
          local.set 0
          block ;; label = @4
            loop ;; label = @5
              local.get 0
              i32.load offset=4
              i32.const -8
              i32.and
              local.get 3
              i32.eq
              br_if 1 (;@4;)
              local.get 1
              i32.const 1
              i32.shl
              local.set 4
              local.get 0
              i32.const 16
              i32.add
              local.get 1
              i32.const 31
              i32.shr_u
              i32.const 2
              i32.shl
              i32.add
              local.tee 1
              i32.load
              local.tee 6
              if ;; label = @6
                local.get 4
                local.set 1
                local.get 6
                local.set 0
                br 1 (;@5;)
              end
            end
            local.get 1
            local.get 2
            i32.store
            local.get 2
            local.get 0
            i32.store offset=24
            local.get 2
            local.get 2
            i32.store offset=12
            local.get 2
            local.get 2
            i32.store offset=8
            br 2 (;@2;)
          end
          local.get 0
          i32.const 8
          i32.add
          local.tee 3
          i32.load
          local.tee 1
          local.get 2
          i32.store offset=12
          local.get 3
          local.get 2
          i32.store
          local.get 2
          local.get 1
          i32.store offset=8
          local.get 2
          local.get 0
          i32.store offset=12
          local.get 2
          i32.const 0
          i32.store offset=24
        else
          i32.const 3132
          local.get 1
          local.get 6
          i32.or
          i32.store
          local.get 4
          local.get 2
          i32.store
          local.get 2
          local.get 4
          i32.store offset=24
          local.get 2
          local.get 2
          i32.store offset=12
          local.get 2
          local.get 2
          i32.store offset=8
        end
      end
      i32.const 3160
      i32.const 3160
      i32.load
      i32.const -1
      i32.add
      local.tee 0
      i32.store
      local.get 0
      if ;; label = @2
        return
      else
        i32.const 3584
        local.set 0
      end
      loop ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        i32.const 8
        i32.add
        local.set 0
        local.get 3
        br_if 0 (;@2;)
      end
      i32.const 3160
      i32.const -1
      i32.store
      return
    end
    local.get 0
    local.get 3
    i32.add
    local.get 3
    i32.store
  )
  (func (;60;) (type 1) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    if ;; label = @1
      local.get 1
      local.get 0
      i32.mul
      local.set 2
      local.get 1
      local.get 0
      i32.or
      i32.const 65535
      i32.gt_u
      if ;; label = @2
        local.get 2
        i32.const -1
        local.get 2
        local.get 0
        i32.div_u
        local.get 1
        i32.eq
        select
        local.set 2
      end
    else
      i32.const 0
      local.set 2
    end
    local.get 2
    call 58
    local.tee 0
    i32.eqz
    if ;; label = @1
      local.get 0
      return
    end
    local.get 0
    i32.const -4
    i32.add
    i32.load
    i32.const 3
    i32.and
    i32.eqz
    if ;; label = @1
      local.get 0
      return
    end
    local.get 0
    i32.const 0
    local.get 2
    call 65
    drop
    local.get 0
  )
  (func (;61;) (type 0) (result i32)
    i32.const 3624
  )
  (func (;62;) (type 4) (param i32) (result i32)
    (local i32 i32 i32)
    block ;; label = @1
      local.get 0
      local.tee 2
      i32.const 3
      i32.and
      if ;; label = @2
        local.get 0
        local.set 1
        local.get 2
        local.set 0
        loop ;; label = @3
          local.get 1
          i32.load8_s
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.tee 0
          i32.const 3
          i32.and
          br_if 0 (;@3;)
          local.get 1
          local.set 0
        end
      end
      loop ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 1
        local.get 0
        i32.load
        local.tee 3
        i32.const -2139062144
        i32.and
        i32.const -2139062144
        i32.xor
        local.get 3
        i32.const -16843009
        i32.add
        i32.and
        i32.eqz
        if ;; label = @3
          local.get 1
          local.set 0
          br 1 (;@2;)
        end
      end
      local.get 3
      i32.const 255
      i32.and
      if ;; label = @2
        loop ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          i32.load8_s
          br_if 0 (;@3;)
        end
      end
    end
    local.get 0
    local.get 2
    i32.sub
  )
  (func (;63;) (type 14)
    nop
  )
  (func (;64;) (type 4) (param i32) (result i32)
    (local i32 i32)
    global.get 5
    i32.load
    local.tee 2
    local.get 0
    i32.const 15
    i32.add
    i32.const -16
    i32.and
    local.tee 0
    i32.add
    local.set 1
    local.get 0
    i32.const 0
    i32.gt_s
    local.get 1
    local.get 2
    i32.lt_s
    i32.and
    local.get 1
    i32.const 0
    i32.lt_s
    i32.or
    if ;; label = @1
      call 2
      drop
      i32.const 12
      call 5
      i32.const -1
      return
    end
    global.get 5
    local.get 1
    i32.store
    local.get 1
    call 1
    i32.gt_s
    if ;; label = @1
      call 0
      i32.eqz
      if ;; label = @2
        global.get 5
        local.get 2
        i32.store
        i32.const 12
        call 5
        i32.const -1
        return
      end
    end
    local.get 2
  )
  (func (;65;) (type 2) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 2
    i32.add
    local.set 4
    local.get 1
    i32.const 255
    i32.and
    local.set 1
    local.get 2
    i32.const 67
    i32.ge_s
    if ;; label = @1
      loop ;; label = @2
        local.get 0
        i32.const 3
        i32.and
        if ;; label = @3
          local.get 0
          local.get 1
          i32.store8
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          br 1 (;@2;)
        end
      end
      local.get 4
      i32.const -4
      i32.and
      local.tee 5
      i32.const 64
      i32.sub
      local.set 6
      local.get 1
      local.get 1
      i32.const 8
      i32.shl
      i32.or
      local.get 1
      i32.const 16
      i32.shl
      i32.or
      local.get 1
      i32.const 24
      i32.shl
      i32.or
      local.set 3
      loop ;; label = @2
        local.get 0
        local.get 6
        i32.le_s
        if ;; label = @3
          local.get 0
          local.get 3
          i32.store
          local.get 0
          local.get 3
          i32.store offset=4
          local.get 0
          local.get 3
          i32.store offset=8
          local.get 0
          local.get 3
          i32.store offset=12
          local.get 0
          local.get 3
          i32.store offset=16
          local.get 0
          local.get 3
          i32.store offset=20
          local.get 0
          local.get 3
          i32.store offset=24
          local.get 0
          local.get 3
          i32.store offset=28
          local.get 0
          local.get 3
          i32.store offset=32
          local.get 0
          local.get 3
          i32.store offset=36
          local.get 0
          local.get 3
          i32.store offset=40
          local.get 0
          local.get 3
          i32.store offset=44
          local.get 0
          local.get 3
          i32.store offset=48
          local.get 0
          local.get 3
          i32.store offset=52
          local.get 0
          local.get 3
          i32.store offset=56
          local.get 0
          local.get 3
          i32.store offset=60
          local.get 0
          i32.const 64
          i32.add
          local.set 0
          br 1 (;@2;)
        end
      end
      loop ;; label = @2
        local.get 0
        local.get 5
        i32.lt_s
        if ;; label = @3
          local.get 0
          local.get 3
          i32.store
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          br 1 (;@2;)
        end
      end
    end
    loop ;; label = @1
      local.get 0
      local.get 4
      i32.lt_s
      if ;; label = @2
        local.get 0
        local.get 1
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        br 1 (;@1;)
      end
    end
    local.get 4
    local.get 2
    i32.sub
  )
  (func (;66;) (type 2) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 8192
    i32.ge_s
    if ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call 4
      return
    end
    local.get 0
    local.set 4
    local.get 0
    local.get 2
    i32.add
    local.set 3
    local.get 0
    i32.const 3
    i32.and
    local.get 1
    i32.const 3
    i32.and
    i32.eq
    if ;; label = @1
      loop ;; label = @2
        local.get 0
        i32.const 3
        i32.and
        if ;; label = @3
          local.get 2
          i32.eqz
          if ;; label = @4
            local.get 4
            return
          end
          local.get 0
          local.get 1
          i32.load8_s
          i32.store8
          local.get 0
          i32.const 1
          i32.add
          local.set 0
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 3
      i32.const -4
      i32.and
      local.tee 2
      i32.const 64
      i32.sub
      local.set 5
      loop ;; label = @2
        local.get 0
        local.get 5
        i32.le_s
        if ;; label = @3
          local.get 0
          local.get 1
          i32.load
          i32.store
          local.get 0
          local.get 1
          i32.load offset=4
          i32.store offset=4
          local.get 0
          local.get 1
          i32.load offset=8
          i32.store offset=8
          local.get 0
          local.get 1
          i32.load offset=12
          i32.store offset=12
          local.get 0
          local.get 1
          i32.load offset=16
          i32.store offset=16
          local.get 0
          local.get 1
          i32.load offset=20
          i32.store offset=20
          local.get 0
          local.get 1
          i32.load offset=24
          i32.store offset=24
          local.get 0
          local.get 1
          i32.load offset=28
          i32.store offset=28
          local.get 0
          local.get 1
          i32.load offset=32
          i32.store offset=32
          local.get 0
          local.get 1
          i32.load offset=36
          i32.store offset=36
          local.get 0
          local.get 1
          i32.load offset=40
          i32.store offset=40
          local.get 0
          local.get 1
          i32.load offset=44
          i32.store offset=44
          local.get 0
          local.get 1
          i32.load offset=48
          i32.store offset=48
          local.get 0
          local.get 1
          i32.load offset=52
          i32.store offset=52
          local.get 0
          local.get 1
          i32.load offset=56
          i32.store offset=56
          local.get 0
          local.get 1
          i32.load offset=60
          i32.store offset=60
          local.get 0
          i32.const 64
          i32.add
          local.set 0
          local.get 1
          i32.const 64
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
      loop ;; label = @2
        local.get 0
        local.get 2
        i32.lt_s
        if ;; label = @3
          local.get 0
          local.get 1
          i32.load
          i32.store
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
    else
      local.get 3
      i32.const 4
      i32.sub
      local.set 2
      loop ;; label = @2
        local.get 0
        local.get 2
        i32.lt_s
        if ;; label = @3
          local.get 0
          local.get 1
          i32.load8_s
          i32.store8
          local.get 0
          local.get 1
          i32.load8_s offset=1
          i32.store8 offset=1
          local.get 0
          local.get 1
          i32.load8_s offset=2
          i32.store8 offset=2
          local.get 0
          local.get 1
          i32.load8_s offset=3
          i32.store8 offset=3
          local.get 0
          i32.const 4
          i32.add
          local.set 0
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          br 1 (;@2;)
        end
      end
    end
    loop ;; label = @1
      local.get 0
      local.get 3
      i32.lt_s
      if ;; label = @2
        local.get 0
        local.get 1
        i32.load8_s
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 4
  )
  (data (;0;) (i32.const 1024) "\08\c9\bc\f3g\e6\09j;\a7\ca\84\85\aeg\bb+\f8\94\fer\f3n<\f16\1d_:\f5O\a5\d1\82\e6\ad\7fR\0eQ\1fl>+\8ch\05\9bk\bdA\fb\ab\d9\83\1fy!~\13\19\cd\e0[\00\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\0a\00\00\00\0b\00\00\00\0c\00\00\00\0d\00\00\00\0e\00\00\00\0f\00\00\00\0e\00\00\00\0a\00\00\00\04\00\00\00\08\00\00\00\09\00\00\00\0f\00\00\00\0d\00\00\00\06\00\00\00\01\00\00\00\0c\00\00\00\00\00\00\00\02\00\00\00\0b\00\00\00\07\00\00\00\05\00\00\00\03\00\00\00\0b\00\00\00\08\00\00\00\0c\00\00\00\00\00\00\00\05\00\00\00\02\00\00\00\0f\00\00\00\0d\00\00\00\0a\00\00\00\0e\00\00\00\03\00\00\00\06\00\00\00\07\00\00\00\01\00\00\00\09\00\00\00\04\00\00\00\07\00\00\00\09\00\00\00\03\00\00\00\01\00\00\00\0d\00\00\00\0c\00\00\00\0b\00\00\00\0e\00\00\00\02\00\00\00\06\00\00\00\05\00\00\00\0a\00\00\00\04\00\00\00\00\00\00\00\0f\00\00\00\08\00\00\00\09\00\00\00\00\00\00\00\05\00\00\00\07\00\00\00\02\00\00\00\04\00\00\00\0a\00\00\00\0f\00\00\00\0e\00\00\00\01\00\00\00\0b\00\00\00\0c\00\00\00\06\00\00\00\08\00\00\00\03\00\00\00\0d\00\00\00\02\00\00\00\0c\00\00\00\06\00\00\00\0a\00\00\00\00\00\00\00\0b\00\00\00\08\00\00\00\03\00\00\00\04\00\00\00\0d\00\00\00\07\00\00\00\05\00\00\00\0f\00\00\00\0e\00\00\00\01\00\00\00\09\00\00\00\0c\00\00\00\05\00\00\00\01\00\00\00\0f\00\00\00\0e\00\00\00\0d\00\00\00\04\00\00\00\0a\00\00\00\00\00\00\00\07\00\00\00\06\00\00\00\03\00\00\00\09\00\00\00\02\00\00\00\08\00\00\00\0b\00\00\00\0d\00\00\00\0b\00\00\00\07\00\00\00\0e\00\00\00\0c\00\00\00\01\00\00\00\03\00\00\00\09\00\00\00\05\00\00\00\00\00\00\00\0f\00\00\00\04\00\00\00\08\00\00\00\06\00\00\00\02\00\00\00\0a\00\00\00\06\00\00\00\0f\00\00\00\0e\00\00\00\09\00\00\00\0b\00\00\00\03\00\00\00\00\00\00\00\08\00\00\00\0c\00\00\00\02\00\00\00\0d\00\00\00\07\00\00\00\01\00\00\00\04\00\00\00\0a\00\00\00\05\00\00\00\0a\00\00\00\02\00\00\00\08\00\00\00\04\00\00\00\07\00\00\00\06\00\00\00\01\00\00\00\05\00\00\00\0f\00\00\00\0b\00\00\00\09\00\00\00\0e\00\00\00\03\00\00\00\0c\00\00\00\0d")
  (data (;1;) (i32.const 1732) "\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\0a\00\00\00\0b\00\00\00\0c\00\00\00\0d\00\00\00\0e\00\00\00\0f\00\00\00\0e\00\00\00\0a\00\00\00\04\00\00\00\08\00\00\00\09\00\00\00\0f\00\00\00\0d\00\00\00\06\00\00\00\01\00\00\00\0c\00\00\00\00\00\00\00\02\00\00\00\0b\00\00\00\07\00\00\00\05\00\00\00\03")
  (data (;2;) (i32.const 2044) "P\0e")
  (data (;3;) (i32.const 2100) "Unknown error code\00The password does not match the supplied hash\00Some of encoded parameters are too long or too short\00Threading failure\00Decoding failed\00Encoding failed\00Missing arguments\00Too many threads\00Not enough threads\00Output pointer mismatch\00There is no such version of Argon2\00Argon2_Context context is NULL\00The allocate memory callback is NULL\00The free memory callback is NULL\00Memory allocation error\00Associated data pointer is NULL, but ad length is not 0\00Secret pointer is NULL, but secret length is not 0\00Salt pointer is NULL, but salt length is not 0\00Password pointer is NULL, but password length is not 0\00Too many lanes\00Too few lanes\00Memory cost is too large\00Memory cost is too small\00Time cost is too large\00Time cost is too small\00Secret is too long\00Secret is too short\00Associated data is too long\00Associated data is too short\00Salt is too long\00Salt is too short\00Password is too long\00Password is too short\00Output is too long\00Output is too short\00Output pointer is NULL\00OK\00,data=\000123456789\00$argon2i$v=\00$argon2d$v=")
)
