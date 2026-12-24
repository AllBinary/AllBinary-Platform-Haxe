/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
package org.allbinary.logic.io.file.directory;

import jre.io.File;
import jre.io.FileFilter;
import org.allbinary.logic.util.visitor.VisitorInterface;

class DirectoryFileVisitor implements VisitorInterface implements FileFilter {
    public function new() {
    }

    public function accept(arg0 : File) : Bool {
        return jre.lang.JavaObject.booleanValue(((cast this.visit_Any((cast arg0 : Any)) : Null<Bool>)));
    }

    public function visit(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.visit_Any(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: visit");
    }

    public function visit_Any(anyType : Any) : Any {
        var file : File = (cast anyType : File);
        var index : Int = 1;
        var aFile : File = file.getParentFile();
        while (((aFile = aFile.getParentFile())) != null) {
            index++;
        }
        if (file.isDirectory() && index < 5) {
            return true;
        }
        return false;
    }

}

