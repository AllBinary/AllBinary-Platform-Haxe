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
package org.allbinary.input.motion.button;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class TouchScreenFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new TouchScreenFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_SINGLETON : TouchScreenFactory;
    private static function get_SINGLETON() : TouchScreenFactory { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : TouchScreenFactory
    #else
    private static final SINGLETON : TouchScreenFactory = new TouchScreenFactory()
    #end
    ;
    private var touch : Bool = false;
    private var multiTouch : Bool = false;
    private var multiTouchDistinct : Bool = false;
    private var touchScreenType : TouchScreenType = TouchScreenTypesFactory.getInstance().NOTOUCH;
    public function new() {
        try {
            this.setTouch(true);
            this.setMultiTouch(false);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, TouchScreenFactory.SINGLETON, commonStrings.GET_INSTANCE, e);
        }
    }

    public static function getInstance() : TouchScreenFactory {
        return TouchScreenFactory.SINGLETON;
    }

    public function setMultiTouch(multiTouch : Bool) : Void {
        this.multiTouch = multiTouch;
    }

    public function isMultiTouch() : Bool {
        return this.multiTouch;
    }

    public function setTouch(touch : Bool) : Void {
        this.touch = touch;
    }

    public function isTouch() : Bool {
        return this.touch;
    }

    public function setMultiTouchDistinct(multiTouchDistinct : Bool) : Void {
        this.multiTouchDistinct = multiTouchDistinct;
    }

    public function isMultiTouchDistinct() : Bool {
        return this.multiTouchDistinct;
    }

    public function setTouchScreenType(touchScreenType : TouchScreenType) : Void {
        this.touchScreenType = touchScreenType;
    }

    public function getTouchScreenType() : TouchScreenType {
        return this.touchScreenType;
    }

    public function toString() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append("TouchScreen: ");
        stringBuffer.appendboolean(this.isTouch());
        stringBuffer.append(" MultiTouch: ");
        stringBuffer.appendboolean(this.isMultiTouch());
        stringBuffer.append(" Distinct MultiTouch: ");
        stringBuffer.appendboolean(this.isMultiTouchDistinct());
        stringBuffer.append(" TouchScreenType: ");
        stringBuffer.append(StringUtil.getInstance().toString(this.getTouchScreenType()));
        return Std.string(stringBuffer);
    }

}

