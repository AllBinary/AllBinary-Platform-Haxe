/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package org.allbinary.media.image;

//import java.awt.image.BufferedImage;
import jre.io.File;
import jre.io.IOException;
import jre.util.Iterator;
//import javax.imageio.IIOImage;
//import javax.imageio.ImageIO;
//import javax.imageio.ImageWriteParam;
//import javax.imageio.ImageWriter;
//import javax.imageio.stream.ImageOutputStream;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.AbFileOutputStream;
import org.allbinary.logic.io.StreamUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.string.CommonStrings;
import org.apache.batik.ext.awt.image.codec.png.PNGImageWriter;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImagePersistanceUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImagePersistanceUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ImagePersistanceUtil;
    private static function get_instance() : ImagePersistanceUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImagePersistanceUtil
    #else
    private static final instance : ImagePersistanceUtil = new ImagePersistanceUtil()
    #end
    ;
    public static function getInstance() : ImagePersistanceUtil {
        return ImagePersistanceUtil.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    // throws Exception
    public function saveWithBatik(file : AbFile, bufferedImage : BufferedImage) : Void {
        final batikPNGImageWriter : PNGImageWriter = new PNGImageWriter();
        final fileOutputStream : AbFileOutputStream = AbFileOutputStream.createFromAbFile(file);
        var jfin_N66301 : Int = 0; var jfinExc_N66301 : Dynamic = null;
        do {
            try {
            {
            batikPNGImageWriter.writeImage(bufferedImage, fileOutputStream);
        }
            } catch (jfinx_N66301 : Dynamic) { jfin_N66301 = 1; jfinExc_N66301 = jfinx_N66301; }
        } while (false);
        {
            fileOutputStream.flush();
            StreamUtil.getInstance().close(fileOutputStream);
        }
        if (jfin_N66301 == 1) throw jfinExc_N66301;
        this.logUtil.putF("Wrote Image: " + file.getAbsolutePath(), this, this.commonStrings.SAVE);
    }

    public function saveWithImageIO(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], String)) && (args[1] == null || Std.isOfType(args[1], BufferedImage))) {
            this.saveWithImageIO_String_BufferedImage(args[0], args[1]);
            return null;
        }
        if (args.length == 2) {
            this.saveWithImageIO_File_BufferedImage(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: saveWithImageIO");
    }

    public function saveWithImageIO_String_BufferedImage(filePath : String, bufferedImage : BufferedImage) : Void {
        this.saveWithImageIO(new File(filePath), bufferedImage);
    }

    public function saveWithImageIO_File_BufferedImage(file : File, bufferedImage : BufferedImage) : Void {
        var writer : ImageWriter = null;
        var ios : ImageOutputStream = null;
        var jfin_N66766 : Int = 0; var jfinExc_N66766 : Dynamic = null;
        do {
            try {
            try {
            final iter : Iterator<Dynamic> = ImageIO.getImageWritersByFormatName("jpeg");
            if (!iter.hasNext()) {
                this.logUtil.putF("Unable to save image to jpeg file type.", this, this.commonStrings.SAVE);
                { jfin_N66766 = 2; break; }
            }
            writer = (cast iter.next() : ImageWriter);
            ios = ImageIO.createImageOutputStream(file);
            writer.setOutput(ios);
            final iwp : ImageWriteParam = writer.getDefaultWriteParam();
            iwp.setCompressionMode(ImageWriteParam.MODE_EXPLICIT);
            iwp.setCompressionQuality(0.95);
            writer.write(null, new IIOImage(bufferedImage, null, null), iwp);
            this.logUtil.putF("Wrote Image: " + file.getAbsolutePath(), this, this.commonStrings.SAVE);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
        }
            } catch (jfinx_N66766 : Dynamic) { jfin_N66766 = 1; jfinExc_N66766 = jfinx_N66766; }
        } while (false);
        {
            try {
                if (ios != null) {
                    ios.flush();
                    try {
                        if (ios != null) {
                            this.logUtil.putF(Std.string(ios), ios, this.commonStrings.CLOSE);
                            ios.close();
                        }
                    } catch (e : haxe.Exception) {
                        this.logUtil.put(commonStrings.EXCEPTION, ios, commonStrings.CLOSE, e);
                    }
                }
                if (writer != null) {
                    writer.dispose();
                }
            } catch (e2 : IOException) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e2);
            }
        }
        if (jfin_N66766 == 1) throw jfinExc_N66766;
        if (jfin_N66766 == 2) return;
    }

    public function new() {
    }
}

