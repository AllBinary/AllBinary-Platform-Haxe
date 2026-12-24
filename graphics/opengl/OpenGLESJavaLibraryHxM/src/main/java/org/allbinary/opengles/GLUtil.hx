/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.opengles;

import jre.nio.Buffer;
import jre.nio.ByteBuffer;
import jre.nio.ByteOrder;
import jre.nio.FloatBuffer;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GLUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GLUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GLUtil;
    private static function get_instance() : GLUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GLUtil
    #else
    private static final instance : GLUtil = new GLUtil()
    #end
    ;
    public static function getInstance() : GLUtil {
        return GLUtil.instance;
    }

    private final BYTES_PER_FLOAT : Int = 4;
    public final NULL_FLOAT_BUFFER : FloatBuffer = ByteBuffer.allocateDirect(0).asFloatBuffer();
    public function makeFloatBuffer3(p_a : Float, p_b : Float, p_c : Float) : FloatBuffer {
        final b : ByteBuffer = ByteBuffer.allocateDirect(3 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        final buffer : FloatBuffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        this.position(buffer, 0);
        return buffer;
    }

    public function makeFloatBuffer4(p_a : Float, p_b : Float, p_c : Float, p_d : Float) : FloatBuffer {
        final b : ByteBuffer = ByteBuffer.allocateDirect(4 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        final buffer : FloatBuffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        buffer.put(p_d);
        this.position(buffer, 0);
        return buffer;
    }

    public function makeFloatBuffer(byteBuffer : ByteBuffer) : FloatBuffer {
        final b : ByteBuffer = ByteBuffer.allocateDirect(cast (byteBuffer.limit() * this.BYTES_PER_FLOAT));
        b.order(ByteOrder.nativeOrder());
        final buffer : FloatBuffer = b.asFloatBuffer();
        var unsigned : Int = 0;
        var v : Float = 0.0;
        while (byteBuffer.hasRemaining()) {
            unsigned = (jre.lang.JavaNumber.toInt(byteBuffer.get())) & 0xFF;
            v = (unsigned) / 255.0;
            buffer.put(v);
        }
        this.position(buffer, 0);
        return buffer;
    }

    public function position(buffer : Buffer, newPosition : Int) : Buffer {
        return buffer.position(newPosition);
    }

    public function rotateUVs(uvs : haxe.ds.Vector<Float>, angleDegrees : Float, pivotU : Float, pivotV : Float) : Void {
        final angleRad : Float = ((jre.lang.JavaNumber.f2d(angleDegrees)) * Math.PI / 180);
        final cosA : Float = Math.cos(angleRad);
        final sinA : Float = Math.sin(angleRad);
        {
            var i : Int = 0;
            while (i < uvs.length) {
            var u : Float = uvs[i];
            var v : Float = uvs[i + 1];
            var du : Float = u - pivotU;
            var dv : Float = v - pivotV;
            var ru : Float = (du * cosA - dv * sinA) + pivotU;
            var rv : Float = (du * sinA + dv * cosA) + pivotV;
            uvs[i] = ru;
            uvs[i + 1] = rv;
                i += 2;
            }
        }
    }

    public function new() {
    }
}

