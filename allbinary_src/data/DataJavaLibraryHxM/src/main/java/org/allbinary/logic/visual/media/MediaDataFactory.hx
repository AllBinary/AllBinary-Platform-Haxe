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
package org.allbinary.logic.visual.media;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class MediaDataFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MediaDataFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MediaDataFactory;
    private static function get_instance() : MediaDataFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MediaDataFactory
    #else
    private static final instance : MediaDataFactory = new MediaDataFactory()
    #end
    ;
    public static function getInstance() : MediaDataFactory {
        return MediaDataFactory.instance;
    }

    public final AVI : MediaData = new MediaData("avi");
    public final BMP : MediaData = new MediaData("bmp");
    public final CEL : MediaData = new MediaData("cel");
    public final FITS : MediaData = new MediaData("fits");
    public final FLI : MediaData = new MediaData("fli");
    public final GBR : MediaData = new MediaData("gbr");
    public final GIF : MediaData = new MediaData("gif");
    public final GIH : MediaData = new MediaData("gih");
    public final JPG : MediaData = new MediaData("jpg");
    public final PIX : MediaData = new MediaData("pix");
    public final PNG : MediaData = new MediaData("png");
    public final PNM : MediaData = new MediaData("pnm");
    public final PSD : MediaData = new MediaData("psd");
    public final PSP : MediaData = new MediaData("psp");
    public final PS : MediaData = new MediaData("ps");
    public final SGI : MediaData = new MediaData("SGI");
    public final SWF : MediaData = new MediaData("swf");
    public final TGA : MediaData = new MediaData("tga");
    public final TIFF : MediaData = new MediaData("tiff");
    public final WMF : MediaData = new MediaData("wmf");
    public function new() {
    }
}

