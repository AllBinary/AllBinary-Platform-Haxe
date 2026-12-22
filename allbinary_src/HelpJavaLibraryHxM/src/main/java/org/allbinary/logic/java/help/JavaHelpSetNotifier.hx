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
package org.allbinary.logic.java.help;

import jre.net.URL;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import javax.help.HelpSet;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class JavaHelpSetNotifier {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_vector = new BasicArrayListD();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_vector : BasicArrayList;
    private static function get_vector() : BasicArrayList { ensureJavaStaticFields(); return jvalue_vector; }
    private static function set_vector(v : BasicArrayList) : BasicArrayList { ensureJavaStaticFields(); return jvalue_vector = v; }
    private static var vector(get, set) : BasicArrayList
    #else
    private static var vector : BasicArrayList = new BasicArrayListD()
    #end
    ;
    public function new() {
    }

    private static function get() : BasicArrayList {
        return JavaHelpSetNotifier.vector;
    }

    public static function isNotified(helpSet : HelpSet) : Bool {
        var isNotified : Bool = false;
        var url : URL = helpSet.getHelpSetURL();
        var size : Int = JavaHelpSetNotifier.vector.size();
        var urlArray : haxe.ds.Vector<Any> = JavaHelpSetNotifier.vector.toArray();
        for (i in 0...size) {
            var nextURL : URL = (cast urlArray[i] : URL);
            if (Reflect.compare(Std.string(url), Std.string(nextURL)) == 0) {
                isNotified = true;
            }
        }
        JavaHelpSetNotifier.vector.add(url);
        return isNotified;
    }

}

