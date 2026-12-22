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
package org.allbinary.logic.java.anyType.clazz.loader;


class ClassLoaderUtil {
    public function new() {
    }

    // throws Exception
    public static function getName(anyType : Any) : String {
        var classLoader : ClassLoader = jre.lang.ClassLoader.getSystemClassLoader();
        if (classLoader != null) {
            return "ClassLoader: " + std.Type.getClassName(std.Type.getClass(classLoader));
        }
        throw new jre.lang.JavaException("Unable to get ClassLoader");
    }

}

