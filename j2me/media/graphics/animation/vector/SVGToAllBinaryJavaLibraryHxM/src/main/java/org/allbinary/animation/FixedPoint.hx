// Generated Code Do Not Modify
package org.allbinary.animation;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class FixedPoint {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FixedPoint();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FixedPoint;
    private static function get_instance() : FixedPoint { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FixedPoint
    #else
    private static final instance : FixedPoint = new FixedPoint()
    #end
    ;
    public static function getInstance() : FixedPoint {
        return FixedPoint.instance;
    }

    public final ONE : Int = 1 << 16;
    public function toFixed(...args : Dynamic) : Dynamic {
        if (args.length == 1 && Std.isOfType(args[0], Float)) {
            return this.toFixed_double(args[0]);
        }
        if (args.length == 1) {
            return this.toFixed_float(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toFixed");
    }

    public function toFixed_double(val : Float) : Int {
        return jre.lang.JavaMath.d2i((val * 65536.0));
    }

    public function toFixed_float(val : Float) : Int {
        return jre.lang.JavaMath.d2i((val * 65536.0));
    }

    public function mul(a : Int, b : Int) : Int {
        return (((haxe.Int64.ofInt(a) * haxe.Int64.ofInt(b)) >> 16)).low;
    }

    public function div(a : Int, b : Int) : Int {
        return ((jre.lang.JavaMath.ldiv(((haxe.Int64.ofInt(a)) << 16), haxe.Int64.ofInt(b)))).low;
    }

    public function toInt(fixed : Int) : Int {
        return fixed >> 16;
    }

    public function new() {
    }
}

