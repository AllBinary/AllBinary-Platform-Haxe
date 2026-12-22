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
package org.allbinary.logic.system.loader;

import jre.lang.reflect.Constructor;
import jre.lang.reflect.Method;
import org.allbinary.string.CommonStrings;

class NativeLibraryHelperWrapper {
    private var libraryName : String = null;
    private var loader : ClassLoader = null;
    private var anyType : Any = null;
    public function new(libraryName : String) {
        this.setLibraryName(libraryName);
    }

    // throws Exception
    public function load() : Void {
        var params : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]);
        params[0] = this.getLibraryName();
        var classes : haxe.ds.Vector<Class<Dynamic>> = haxe.ds.Vector.fromArrayCopy([for (index in 0...1) null]);
        classes[0] = std.Type.getClass(this.getLibraryName());
        this.loader = new NativeLibraryClassLoader(jre.lang.ClassLoader.getSystemClassLoader());
        var myClass : Class<Dynamic> = this.loader.loadClass("dynamic.NativeLibraryHelper");
        var constructor : Constructor = jre.lang.JavaClass.getConstructor(myClass);
        this.anyType = constructor.newInstance(params);
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(this.anyType), commonStrings.LOAD);
        method.invoke(this.anyType, null);
    }

    public function unload() : Void {
        this.anyType = null;
        this.loader = null;
        null;
        null;
    }

    public function toString() : String {
        return "Library: " + this.getLibraryName();
    }

    public function getLibraryName() : String {
        return this.libraryName;
    }

    public function setLibraryName(libraryName : String) : Void {
        this.libraryName = libraryName;
    }

}

