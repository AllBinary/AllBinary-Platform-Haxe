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

//import org.allbinary.data.tree.dom.document.DomDocumentHelper;
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.data.tree.dom) class XslHelper {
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
            jvalue_instance = new XslHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private var processor : XslHelper_Processor = XslHelper_Processor.JAXP;
    public function getProcessor() : XslHelper_Processor {
        return this.processor;
    }

    public function setProcessor(processor : XslHelper_Processor) : Void {
        this.processor = Objects.requireNonNull(processor);
    }

    public function newTransformerFactory() : TransformerFactory {
        return this.processor.newTransformerFactory();
    }

    #if cpp
    private static var jvalue_instance : XslHelper;
    private static function get_instance() : XslHelper { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : XslHelper
    #else
    private static final instance : XslHelper = new XslHelper()
    #end
    ;
    public static function getInstance() : XslHelper {
        return XslHelper.instance;
    }

    public function new() {
    }

    public function translate(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], StreamSource)) && (args[1] == null || Std.isOfType(args[1], StreamSource)) && (args[2] == null || Std.isOfType(args[2], StreamResult))) {
            return this.translate_StreamSource_StreamSource_StreamResult(args[0], args[1], args[2]);
        }
        if (args.length == 4) {
            return this.translate_URIResolver_StreamSource_StreamSource_StreamResult(args[0], args[1], args[2], args[3]);
        }
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], StreamSource)) && (args[1] == null || Std.isOfType(args[1], Document))) {
            return this.translate_StreamSource_Document(args[0], args[1]);
        }
        if (args.length == 2) {
            return this.translate_StreamSource_StreamSource(args[0], args[1]);
        }
        if (args.length == 3) {
            return this.translate_URIResolver_StreamSource_StreamSource(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: translate");
    }

    // throws Exception
    public function translate_StreamSource_StreamSource_StreamResult(xsltStreamSource : StreamSource, xmlStreamSource : StreamSource, streamResult : StreamResult) : OutputStream {
        try {
            final transformerFactory : TransformerFactory = this.newTransformerFactory();
            final transformer : Transformer = transformerFactory.newTransformer(xsltStreamSource);
            transformer.transform(xmlStreamSource, streamResult);
            return streamResult.getOutputStream();
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    // throws Exception
    public function translate_URIResolver_StreamSource_StreamSource_StreamResult(resolver : URIResolver, xsltStreamSource : StreamSource, xmlStreamSource : StreamSource, streamResult : StreamResult) : OutputStream {
        try {
            final tFactory : TransformerFactory = this.newTransformerFactory();
            tFactory.setURIResolver(resolver);
            final transformer : Transformer = tFactory.newTransformer(xsltStreamSource);
            transformer.transform(xmlStreamSource, streamResult);
            return streamResult.getOutputStream();
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    // throws Exception
    public function translateTemplate(templates : Templates, xmlStreamSource : StreamSource) : String {
        try {
            final outputStream : ByteArrayOutputStream = new ByteArrayOutputStream();
            final streamResult : StreamResult = new StreamResult(outputStream);
            templates.newTransformer().transform(xmlStreamSource, streamResult);
            return Std.string(streamResult.getOutputStream());
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    // throws Exception
    public function translate_StreamSource_Document(xsltStreamSource : StreamSource, xmlDocument : Document) : String {
        try {
            final outputStream : ByteArrayOutputStream = new ByteArrayOutputStream();
            return Std.string(this.translate(xsltStreamSource, new StreamSource(new StringBufferInputStream(XmlDocumentHelper.toString(xmlDocument))), new StreamResult(outputStream)));
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    // throws Exception
    public function translate_StreamSource_StreamSource(xsltStreamSource : StreamSource, xmlStreamSource : StreamSource) : String {
        try {
            final outputStream : ByteArrayOutputStream = new ByteArrayOutputStream();
            return Std.string(this.translate(xsltStreamSource, xmlStreamSource, new StreamResult(outputStream)));
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    // throws Exception
    public function translate_URIResolver_StreamSource_StreamSource(resolver : URIResolver, xsltStreamSource : StreamSource, xmlStreamSource : StreamSource) : String {
        try {
            final outputStream : ByteArrayOutputStream = new ByteArrayOutputStream();
            return Std.string(this.translate(resolver, xsltStreamSource, xmlStreamSource, new StreamResult(outputStream)));
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    // throws Exception
    public function export(outputFile : File, xsltFilePath : String, xmlDocument : Document) : Void {
        try {
            outputFile.createNewFile();
            this.translate(new StreamSource(xsltFilePath), new StreamSource(new StringBufferInputStream(XmlDocumentHelper.toString(xmlDocument))), new StreamResult(outputFile));
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

}

