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
package org.allbinary.data.tree.dom;

import jre.io.ByteArrayOutputStream;
import jre.io.File;
import jre.io.OutputStream;
import jre.io.StringBufferInputStream;
//import java.util.Objects;
import jre.util.concurrent.Callable;
import jre.util.jfunction.Supplier;
//import javax.xml.transform.Source;
//import javax.xml.transform.Templates;
//import javax.xml.transform.Transformer;
//import javax.xml.transform.TransformerFactory;
//import javax.xml.transform.TransformerFactoryConfigurationError;
//import javax.xml.transform.URIResolver;
//import javax.xml.transform.stream.StreamResult;
//import javax.xml.transform.stream.StreamSource;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.w3c.dom.Document;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.data.tree.dom) class XslHelper_Processor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_GAE = named("GAE", "org.apache.xalan.processor.TransformerFactoryImpl");
            jvalue_JAXP = new XslHelper_Processor("JAXP", jre.lang.JavaLambda.refType(Supplier, TransformerFactory, "newInstance"));
            jvalue_JDK_XSLTC = named("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl");
            jvalue_SAXON = named("SAXON", "net.sf.saxon.TransformerFactoryImpl");
            jvalue_XALAN = named("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl");
            jvalue_QUIXSLT = new XslHelper_Processor("QUIXSLT", jre.lang.JavaLambda.refType(Supplier, XslHelper_Processor, "newQuiXsltFactory"));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final QUIXSLT_FACTORY_PROPERTY : String = "allbinary.xslt.quixslt.factory";
    #if cpp
    private static var jvalue_GAE : XslHelper_Processor;
    private static function get_GAE() : XslHelper_Processor { ensureJavaStaticFields(); return jvalue_GAE; }
    public static var GAE(get, never) : XslHelper_Processor
    #else
    public static final GAE : XslHelper_Processor = named("GAE", "org.apache.xalan.processor.TransformerFactoryImpl")
    #end
    ;
    #if cpp
    private static var jvalue_JAXP : XslHelper_Processor;
    private static function get_JAXP() : XslHelper_Processor { ensureJavaStaticFields(); return jvalue_JAXP; }
    public static var JAXP(get, never) : XslHelper_Processor
    #else
    public static final JAXP : XslHelper_Processor = new XslHelper_Processor("JAXP", jre.lang.JavaLambda.refType(Supplier, TransformerFactory, "newInstance"))
    #end
    ;
    #if cpp
    private static var jvalue_JDK_XSLTC : XslHelper_Processor;
    private static function get_JDK_XSLTC() : XslHelper_Processor { ensureJavaStaticFields(); return jvalue_JDK_XSLTC; }
    public static var JDK_XSLTC(get, never) : XslHelper_Processor
    #else
    public static final JDK_XSLTC : XslHelper_Processor = named("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl")
    #end
    ;
    #if cpp
    private static var jvalue_SAXON : XslHelper_Processor;
    private static function get_SAXON() : XslHelper_Processor { ensureJavaStaticFields(); return jvalue_SAXON; }
    public static var SAXON(get, never) : XslHelper_Processor
    #else
    public static final SAXON : XslHelper_Processor = named("SAXON", "net.sf.saxon.TransformerFactoryImpl")
    #end
    ;
    #if cpp
    private static var jvalue_XALAN : XslHelper_Processor;
    private static function get_XALAN() : XslHelper_Processor { ensureJavaStaticFields(); return jvalue_XALAN; }
    public static var XALAN(get, never) : XslHelper_Processor
    #else
    public static final XALAN : XslHelper_Processor = named("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl")
    #end
    ;
    #if cpp
    private static var jvalue_QUIXSLT : XslHelper_Processor;
    private static function get_QUIXSLT() : XslHelper_Processor { ensureJavaStaticFields(); return jvalue_QUIXSLT; }
    public static var QUIXSLT(get, never) : XslHelper_Processor
    #else
    public static final QUIXSLT : XslHelper_Processor = new XslHelper_Processor("QUIXSLT", jre.lang.JavaLambda.refType(Supplier, XslHelper_Processor, "newQuiXsltFactory"))
    #end
    ;
    private final name : String;
    private final factory : Supplier<TransformerFactory>;
    public function new(name : String, factory : Supplier<TransformerFactory>) {
        this.name = name;
        this.factory = factory;
    }

    private static function named(name : String, factoryClass : String) : XslHelper_Processor {
        return new XslHelper_Processor(name, jre.lang.JavaLambda.of(Supplier, function() return loadFactory(factoryClass)));
    }

    private static function loadFactory(factoryClass : String) : TransformerFactory {
        return TransformerFactory.newInstance(factoryClass, Thread.currentThread().getContextClassLoader());
    }

    private static function newQuiXsltFactory() : TransformerFactory {
        final factoryClass : String = StringTools.trim(System.getProperty(QUIXSLT_FACTORY_PROPERTY, ""));
        if ((factoryClass.length == 0)) {
            throw new TransformerFactoryConfigurationError("QuiXSLT requires a JAXP adapter on the classpath. Set " + QUIXSLT_FACTORY_PROPERTY + " to its TransformerFactory class name.");
        }
        return loadFactory(factoryClass);
    }

    public function newTransformerFactory() : TransformerFactory {
        return this.factory.get();
    }

    public function toString() : String {
        return this.name;
    }

}

