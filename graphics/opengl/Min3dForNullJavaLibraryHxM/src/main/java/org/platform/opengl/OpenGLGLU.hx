// Generated Code Do Not Modify
package org.platform.opengl;

import javax.microedition.khronos.opengles.GL10;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLGLU {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLGLU();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLGLU;
    private static function get_instance() : OpenGLGLU { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLGLU
    #else
    private static final instance : OpenGLGLU = new OpenGLGLU()
    #end
    ;
    public static function getInstance() : OpenGLGLU {
        return OpenGLGLU.instance;
    }

    public function gluLookAt(gl : GL10, eyeX : Float, eyeY : Float, eyeZ : Float, centerX : Float, centerY : Float, centerZ : Float, upX : Float, upY : Float, upZ : Float) : Void {
        throw new jre.lang.JavaException();
    }

    public function gluProject(gl : GL10, objX : Float, objY : Float, objZ : Float, model : haxe.ds.Vector<Float>, modelOffset : Int, project : haxe.ds.Vector<Float>, projectOffset : Int, view : haxe.ds.Vector<Int>, viewOffset : Int, win : haxe.ds.Vector<Float>, winOffset : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function gluUnProject(gl : GL10, winX : Float, winY : Float, winZ : Float, model : haxe.ds.Vector<Float>, modelOffset : Int, project : haxe.ds.Vector<Float>, projectOffset : Int, view : haxe.ds.Vector<Int>, viewOffset : Int, obj : haxe.ds.Vector<Float>, objOffset : Int) : Int {
        throw new jre.lang.JavaException();
    }

    public function glFrustumf(gl : GL10, lt : Float, rt : Float, btm : Float, top : Float, zNear : Float, zFar : Float) : Void {
        throw new jre.lang.JavaException();
    }

    public function new() {
    }
}

