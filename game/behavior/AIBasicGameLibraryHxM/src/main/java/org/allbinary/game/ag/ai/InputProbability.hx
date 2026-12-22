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
package org.allbinary.game.ag.ai;

import org.allbinary.logic.StdUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class InputProbability {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_INPUT_PROBABILITY = SmallIntegerSingletonFactory.getInstance().getAt(0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_INPUT_PROBABILITY : Null<Int>;
    private static function get_INPUT_PROBABILITY() : Null<Int> { ensureJavaStaticFields(); return jvalue_INPUT_PROBABILITY; }
    private static function set_INPUT_PROBABILITY(v : Null<Int>) : Null<Int> { ensureJavaStaticFields(); return jvalue_INPUT_PROBABILITY = v; }
    public static var INPUT_PROBABILITY(get, set) : Null<Int>
    #else
    public static var INPUT_PROBABILITY : Null<Int> = SmallIntegerSingletonFactory.getInstance().getAt(0)
    #end
    ;
    private final likelyhoodIntegerArray : haxe.ds.Vector<haxe.ds.Vector<Null<Int>>>;
    private final repeatLikelyhoodIntegerArray : haxe.ds.Vector<Null<Int>>;
    private final max : Int;
    private final timeDelayHelper : TimeDelayHelper;
    public function new(likelyhoodIntegerArray : haxe.ds.Vector<haxe.ds.Vector<Null<Int>>>, repeatLikelyhoodIntegerArray : haxe.ds.Vector<Null<Int>>, max : Int, timeDelayHelper : TimeDelayHelper) {
        this.likelyhoodIntegerArray = likelyhoodIntegerArray;
        this.repeatLikelyhoodIntegerArray = repeatLikelyhoodIntegerArray;
        this.max = max;
        this.timeDelayHelper = timeDelayHelper;
    }

    public function getLikelyhoodIntegerArray() : haxe.ds.Vector<haxe.ds.Vector<Null<Int>>> {
        return this.likelyhoodIntegerArray;
    }

    public function getRepeatLikelyhoodIntegerArray() : haxe.ds.Vector<Null<Int>> {
        return this.repeatLikelyhoodIntegerArray;
    }

    public function getMax() : Int {
        return this.max;
    }

    public function getTimeDelayHelper() : TimeDelayHelper {
        return this.timeDelayHelper;
    }

    public function toHashtable() : ABHashtable<Any, Any> {
        var hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
        hashtable.put(InputProbability.INPUT_PROBABILITY, this);
        return hashtable;
    }

}

