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
package views.compound;

import jre.io.InputStream;
//import javax.xml.transform.URIResolver;
import org.allbinary.data.tree.dom.BasicUriResolver;
import org.allbinary.data.tree.dom.StoreUriResolver;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory;
import org.allbinary.logic.visual.transform.AbTransformer;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import views.compound.objectConfig.CompoundContextTransformInfoObjectConfig;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CompoundTransform extends AbTransformer {
    public final logUtil_CompoundTransform : LogUtil;
    private final abeClientInformation : AbeClientInformationInterface;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_CompoundTransform = LogUtil.getInstance();
        this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        this.setURIResolver((cast new StoreUriResolver(this.getTransformInfoInterface(), (cast this.getURIResolver() : BasicUriResolver)) : URIResolver));
        var objectConfig : CompoundContextTransformInfoObjectConfig = new CompoundContextTransformInfoObjectConfig(this.abeClientInformation, this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc());
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_CompoundTransform.putF("\nObjectConfig: \n" + Std.string(objectConfig), this, this.commonStrings.CONSTRUCTOR);
        }
        var templateInputStream : InputStream = objectConfig.createInputStream();
        this.setInputStream(templateInputStream);
    }

}

