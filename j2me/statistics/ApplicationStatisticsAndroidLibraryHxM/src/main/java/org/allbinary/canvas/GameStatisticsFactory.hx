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
package org.allbinary.canvas;

import org.allbinary.logic.string.StringMaker;

//ActualPlatform
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameStatisticsFactory extends AndroidGameStatistics {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SINGLETON = new GameStatisticsFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SINGLETON : AndroidGameStatistics;
    private static function get_SINGLETON() : AndroidGameStatistics { ensureJavaStaticFields(); return jvalue_SINGLETON; }
    private static var SINGLETON(get, never) : AndroidGameStatistics
    #else
    private static final SINGLETON : AndroidGameStatistics = new GameStatisticsFactory()
    #end
    ;
    public static function getInstance() : AndroidGameStatistics {
        return GameStatisticsFactory.SINGLETON;
    }

    private var stringBuffer : StringMaker;
    public override function add(string : String) : Void {
        if (this.stringBuffer.length() > 12000) {
            this.stringBuffer.delete(0, this.stringBuffer.length());
            this.stringBuffer.append("Old Stats Cleared");
        }
        this.stringBuffer.append(string);
    }

    public override function toString() : String {
        return Std.string(new StringMaker().append(super.toString()).append(Std.string(this.stringBuffer)));
    }

    public function new() {
        super();
        this.stringBuffer = new StringMaker();
    }
}

