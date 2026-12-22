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
package org.allbinary.logic.visual.transform;

import jre.io.InputStream;
import jre.io.StringBufferInputStream;
//import javax.xml.transform.URIResolver;
//import javax.xml.transform.stream.StreamSource;
import org.allbinary.data.tree.dom.XslHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator;
import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class AbTransformer implements BasicTransformerInterface {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    private var transformInfoInterface : TransformInfoInterface;
    private var inputStream : InputStream = null;
    private var uriResolver : URIResolver = null;
    public function new(transformInfoInterface : TransformInfoInterface) {
        this.transformInfoInterface = transformInfoInterface;
    }

    public function getTransformInfoInterface() : TransformInfoInterface {
        return this.transformInfoInterface;
    }

    public function setInputStream(inputStream : InputStream) : Void {
        this.inputStream = inputStream;
    }

    public function setURIResolver(uriResolver : URIResolver) : Void {
        this.uriResolver = uriResolver;
    }

    public function getInputStream() : InputStream {
        return this.inputStream;
    }

    public function getURIResolver() : URIResolver {
        return this.uriResolver;
    }

    public function getStreamSource() : StreamSource {
        return new StreamSource(this.getInputStream());
    }

    // throws Exception
    public function translate(xmlDocumentStr : String) : String {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XMLLOGGING)) {
                this.logUtil.putF("xml: \n" + xmlDocumentStr, this, "translate(String xmlDocumentStr)");
            }
            if (this.getURIResolver() == null) {
                throw new jre.lang.JavaException("No URIResolver");
            }
            var result : String = XslHelper.getInstance().translate(this.getURIResolver(), new StreamSource(this.getInputStream()), new StreamSource(new StringBufferInputStream(xmlDocumentStr)));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGING)) {
                this.logUtil.putF("translated xml: " + result, this, "translate(String xmlDocumentStr)");
            }
            var transformInfoObjectConfigGeneratorInterface : TransformInfoObjectConfigGenerator = TransformInfoObjectConfigGeneratorFactory.getInstance().getInstanceFor(this.getTransformInfoInterface());
            return transformInfoObjectConfigGeneratorInterface.process(result);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil.put(this.transformInfoInterface.log(), this, "translate(document)", e);
            }
            throw e;
        }
    }

}

