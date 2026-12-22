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
//import java.util.concurrent.Callable;
//import java.util.function.Supplier;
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

// Caches a single stylesheet and recompiles it when the selected processor changes. 
@:allow(org.allbinary.data.tree.dom) class XslHelper_TemplatesCache {
    private final resolver : URIResolver;
    private var processor : XslHelper_Processor = null;
    private var templates : Templates = null;
    public function new(resolver : URIResolver) {
        this.resolver = resolver;
    }

    // throws Exception
    // synchronized
    public function get(stylesheet : Callable<Dynamic>) : Templates {
        final selected : XslHelper_Processor = XslHelper.getInstance().getProcessor();
        if (this.templates == null || this.processor != selected) {
            final factory : TransformerFactory = selected.newTransformerFactory();
            factory.setURIResolver(this.resolver);
            this.templates = factory.newTemplates(stylesheet.call());
            this.processor = selected;
        }
        return this.templates;
    }

}

