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
package org.allbinary.logic.io;

import jre.io.FileNotFoundException;
import jre.io.FileOutputStream;
import jre.io.IOException;
import jre.io.OutputStream;
//import java.nio.channels.FileChannel;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.file.AbFileNativeUtil;

class AbFileOutputStream extends OutputStream {
    // throws FileNotFoundException
    public static function createFromAbFile(file : AbFile) : AbFileOutputStream {
        return new AbFileOutputStream(new FileOutputStream(AbFileNativeUtil.get(file)));
    }

    // throws FileNotFoundException
    public static function createFromAbFileAppend(file : AbFile, append : Bool) : AbFileOutputStream {
        return new AbFileOutputStream(new FileOutputStream(file.getPath()));
    }

    // throws FileNotFoundException
    public static function createFromFilePath(name : String) : AbFileOutputStream {
        return new AbFileOutputStream(new FileOutputStream(name));
    }

    // throws FileNotFoundException
    public static function createFromFilePathAppend(name : String, append : Bool) : AbFileOutputStream {
        return new AbFileOutputStream(new FileOutputStream(name));
    }

    private var fileOutputStream : FileOutputStream;
    public function new(fileOutputStream : FileOutputStream) {
        super();
        this.fileOutputStream = fileOutputStream;
    }

    // throws IOException
    public override function close() : Void {
        this.fileOutputStream.close();
    }

    public function getChannel() : FileChannel {
        return this.fileOutputStream.getChannel();
    }

    public override function write(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || jre.lang.JavaObject.isArray(args[0]))) {
            this.write_byteArray(args[0]);
            return null;
        }
        if (args.length == 3 && (args[0] == null || jre.lang.JavaObject.isArray(args[0])) && Std.isOfType(args[1], Int) && Std.isOfType(args[2], Int)) {
            this.write_byteArray_int_int(args[0], args[1], args[2]);
            return null;
        }
        if (args.length == 1 && Std.isOfType(args[0], Int)) {
            this.write_int(args[0]);
            return null;
        }
        return super.write(...args);
    }

    // throws IOException
    public override function write_byteArray(buffer : haxe.ds.Vector<Int>) : Void {
        this.fileOutputStream.write(buffer);
    }

    // throws IOException
    public override function write_byteArray_int_int(buffer : haxe.ds.Vector<Int>, offset : Int, count : Int) : Void {
        this.fileOutputStream.write(buffer, offset, count);
    }

    // throws IOException
    public override function write_int(b : Int) : Void {
        this.fileOutputStream.write(b);
    }

}

