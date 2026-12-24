// Generated Code Do Not Modify
package org.allbinary.animation;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class PGUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PGUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PGUtil;
    private static function get_instance() : PGUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PGUtil
    #else
    private static final instance : PGUtil = new PGUtil()
    #end
    ;
    public static function getInstance() : PGUtil {
        return PGUtil.instance;
    }

    public function flattenCubicBezier(x0 : Int, y0 : Int, x1 : Int, y1 : Int, x2 : Int, y2 : Int, x3 : Int, y3 : Int, outX : haxe.ds.Vector<Int>, outY : haxe.ds.Vector<Int>, count : haxe.ds.Vector<Int>, maxPoints : Int) : Void {
        final fixedPoint : FixedPoint = FixedPoint.getInstance();
        var steps : Int = 10;
        for (i in 1...steps + 1) {
            var t : Int = fixedPoint.div(fixedPoint.toFixed_double(i), fixedPoint.toFixed_float(steps));
            var mt : Int = fixedPoint.ONE - t;
            var mt3 : Int = fixedPoint.mul(fixedPoint.mul(mt, mt), mt);
            var mt2t3 : Int = 3 * fixedPoint.mul(fixedPoint.mul(mt, mt), t);
            var mtt23 : Int = 3 * fixedPoint.mul(fixedPoint.mul(mt, t), t);
            var t3 : Int = fixedPoint.mul(fixedPoint.mul(t, t), t);
            var x : Int = fixedPoint.mul(mt3, x0) + fixedPoint.mul(mt2t3, x1) + fixedPoint.mul(mtt23, x2) + fixedPoint.mul(t3, x3);
            var y : Int = fixedPoint.mul(mt3, y0) + fixedPoint.mul(mt2t3, y1) + fixedPoint.mul(mtt23, y2) + fixedPoint.mul(t3, y3);
            if (count[0] < maxPoints) {
                outX[count[0]] = x;
                outY[count[0]] = y;
                count[0]++;
            }
        }
    }

    public function new() {
    }
}

