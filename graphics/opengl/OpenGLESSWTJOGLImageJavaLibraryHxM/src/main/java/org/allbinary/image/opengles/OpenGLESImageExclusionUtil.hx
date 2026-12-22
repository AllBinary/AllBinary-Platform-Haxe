/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.image.opengles;

import javax.microedition.lcdui.Image;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class OpenGLESImageExclusionUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new OpenGLESImageExclusionUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : OpenGLESImageExclusionUtil;
    private static function get_instance() : OpenGLESImageExclusionUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : OpenGLESImageExclusionUtil
    #else
    private static final instance : OpenGLESImageExclusionUtil = new OpenGLESImageExclusionUtil()
    #end
    ;
    public static function getInstance() : OpenGLESImageExclusionUtil {
        return OpenGLESImageExclusionUtil.instance;
    }

    private final EXCLUSION : String = "font";
    public final list : BasicArrayList = new BasicArrayListD();
    public function new() {
    }

    public function isCustomScaling(image : Image) : Bool {
        final imageName : String = image.getName();
        var isNormalScaling : Bool = this.list.size() == 0 || StringTools.startsWith(imageName, this.EXCLUSION);
        if (isNormalScaling) {
            return false;
        } else {
            final size : Int = this.list.size();
            var name : String = null;
            for (index in 0...size) {
                name = (cast this.list.get(index) : String);
                if (StringTools.startsWith(imageName, name)) {
                    isNormalScaling = true;
                }
            }
        }
        if (isNormalScaling) {
            return false;
        } else {
            return true;
        }
    }

}

