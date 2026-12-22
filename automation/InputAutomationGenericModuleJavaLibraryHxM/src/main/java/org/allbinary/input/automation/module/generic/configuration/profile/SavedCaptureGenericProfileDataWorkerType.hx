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
package org.allbinary.input.automation.module.generic.configuration.profile;

import org.allbinary.input.media.image.InputImageType;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SavedCaptureGenericProfileDataWorkerType extends GenericProfileDataWorkerType {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_SAVED_CAPTURE = new SavedCaptureGenericProfileDataWorkerType("Saved " + InputImageType.CAPTURE.getName(), "c:\\share\\captures\\2\\", 100);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_SAVED_CAPTURE : SavedCaptureGenericProfileDataWorkerType;
    private static function get_SAVED_CAPTURE() : SavedCaptureGenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_SAVED_CAPTURE; }
    private static function set_SAVED_CAPTURE(v : SavedCaptureGenericProfileDataWorkerType) : SavedCaptureGenericProfileDataWorkerType { ensureJavaStaticFields(); return jvalue_SAVED_CAPTURE = v; }
    public static var SAVED_CAPTURE(get, set) : SavedCaptureGenericProfileDataWorkerType
    #else
    public static var SAVED_CAPTURE : SavedCaptureGenericProfileDataWorkerType = new SavedCaptureGenericProfileDataWorkerType("Saved " + InputImageType.CAPTURE.getName(), "c:\\share\\captures\\2\\", 100)
    #end
    ;
    private var path : String = null;
    private var lastFrame : Int = 0;
    public function new(name : String, path : String, lastFrame : Int) {
        super(name);
        this.setPath(path);
        this.setLastFrame(lastFrame);
    }

    public function getPath() : String {
        return this.path;
    }

    public function setPath(path : String) : Void {
        this.path = path;
    }

    public function getLastFrame() : Int {
        return this.lastFrame;
    }

    public function setLastFrame(lastFrame : Int) : Void {
        this.lastFrame = lastFrame;
    }

}

