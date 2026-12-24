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
package org.allbinary.image;

import jre.io.InputStream;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.NullImage;
import org.allbinary.TsUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.game.gd.resource.GDResources;
import org.allbinary.logic.ABSystemWrapper;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.system.Memory;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageCache extends ImageCacheBase {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_IMAGE_CACHE = new ImageCache();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_IMAGE_CACHE : ImageCache;
    private static function get_NULL_IMAGE_CACHE() : ImageCache { ensureJavaStaticFields(); return jvalue_NULL_IMAGE_CACHE; }
    public static var NULL_IMAGE_CACHE(get, never) : ImageCache
    #else
    public static final NULL_IMAGE_CACHE : ImageCache = new ImageCache()
    #end
    ;
    public final logUtil_ImageCache : LogUtil;
    public final commonStrings : CommonStrings;
    private final systemWrapper : ABSystemWrapper;
    private final tsUtil : TsUtil;
    public function new() {
        super();
        this.logUtil_ImageCache = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.systemWrapper = ABSystemWrapper.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }

    public override function get(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], String)) && Std.isOfType(args[1], Int) && Std.isOfType(args[2], Int)) {
            return this.get_String_int_int(args[0], args[1], args[2]);
        }
        if (args.length == 1) {
            return this.get_Any(args[0]);
        }
        return super.get(...args);
    }

    // throws Exception
    public override function get_String_int_int(caller : String, width : Int, height : Int) : Image {
        var foundIndex : Int = this.getIndexWH(width, height);
        var image : Image = this.getFromAvailable(foundIndex, width, height);
        if (image == NullImage.NULL_IMAGE) {
            this.volume += width * height;
            if (this.volume > 32000) {
                this.tsUtil.gc();
                this.volume = 0;
            }
            image = this.createImage_String_int_int(caller, width, height);
            if (foundIndex == -1) {
                foundIndex = this.nextIndex;
                this.widths[this.nextIndex] = width;
                this.heights[this.nextIndex] = height;
                this.nextIndex++;
            }
            this.listOfList[foundIndex].add(image);
        }
        return image;
    }

    // throws Exception
    public function get_Any(key : Any) : Image {
        final resourceUtil : ResourceUtil = ResourceUtil.getInstance();
        final resourceId : Null<Int> = resourceUtil.getResourceId((cast key : String));
        var image : Image = this.getImage(resourceId);
        if (image == NullImage.NULL_IMAGE) {
            final inputStream : InputStream = null;
            try {
                this.logUtil_ImageCache.putF(Memory.getInfo(), this, this.commonStrings.GET);
                image = this.createImage_Any_InputStream(key, inputStream);
            } catch (e : haxe.Exception) {
                this.logUtil_ImageCache.put("Exception: Trying Again After GC", this, this.commonStrings.GET, e);
                this.logUtil_ImageCache.putF(Std.string(new StringMaker().append("InputStream: ").append(Std.string(inputStream))), this, this.commonStrings.GET);
                this.tsUtil.gc();
                this.tsUtil.gc();
                this.logUtil_ImageCache.putF(Memory.getInfo(), this, this.commonStrings.GET);
                Sys.sleep(haxe.Int64.toInt(100) / 1000);
                image = this.createImage_Any_InputStream(key, inputStream);
            }
            this.hashtable.put(resourceId, image);
        }
        return image;
    }

    public function getIndex(key : Any) : Int {
        final gdResources : GDResources = GDResources.getInstance();
        final resourceStringArray : haxe.ds.Vector<String> = gdResources.resourceStringArray;
        final size : Int = resourceStringArray.length;
        for (index in 0...size) {
            if (resourceStringArray[index] == key) {
                return index;
            }
        }
        this.logUtil_ImageCache.putF(Std.string(new StringMaker().append("unable to find key: ").append(StringUtil.getInstance().toString(key))), this, this.commonStrings.RUN);
        throw new jre.lang.JavaException();
    }

    public override function createImage(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[1] == null || Std.isOfType(args[1], InputStream))) {
            return this.createImage_Any_InputStream(args[0], args[1]);
        }
        return super.createImage(...args);
    }

    // throws Exception
    public function createImage_Any_InputStream(key : Any, inputStream : InputStream) : Image {
        return Image.createImageLater((cast key : String), -1, -1);
    }

    public function isLazy() : Bool {
        throw new jre.lang.JavaException();
    }

}

