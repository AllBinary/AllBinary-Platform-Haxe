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
package org.allbinary;

import javax.microedition.lcdui.Image;
import org.allbinary.string.CommonStrings;
import org.eclipse.swt.graphics.Resource;
import org.microemu.device.swt.SwtMutableImage;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DisposalUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DisposalUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : DisposalUtil;
    private static function get_instance() : DisposalUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DisposalUtil
    #else
    private static final instance : DisposalUtil = new DisposalUtil()
    #end
    ;
    public static function getInstance() : DisposalUtil {
        return DisposalUtil.instance;
    }

    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function disposeImage(image : Image) : Void {
        if (image == null) {
            return;
        }
        if (image.isMutable()) {
            final mutableImage : SwtMutableImage = (cast image : SwtMutableImage);
            this.disposeResource((cast mutableImage.getImage() : Resource));
        } else {
        }
    }

    public function disposeResource(resource : Resource) : Void {
        if (!resource.isDisposed()) {
            trace(this.commonStrings.CLOSE);
            resource.dispose();
        }
    }

    public function new() {
    }
}

