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
package views.business.context.modules.storefront.customizer.template.objectConfig;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoDomNodeView;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.TransformInfosData;
import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class InsertTemplateCustomizerTransformInfoObjectConfig extends NoTemplateTransformInfoObjectConfig {
    public var logUtil_InsertTemplateCustomizerTransformInfoObjectConfig : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(InsertTemplateCustomizerTransformInfoObjectConfig);
        if (args.length == 1) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            super(transformInfoInterface);
        this.logUtil_InsertTemplateCustomizerTransformInfoObjectConfig = LogUtil.getInstance();
            this._newInsertTemplateCustomizerTransformInfoObjectConfig0(transformInfoInterface);
        }
        else if (args.length == 2) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final document : Document = args[1];
            super(transformInfoInterface, document);
        this.logUtil_InsertTemplateCustomizerTransformInfoObjectConfig = LogUtil.getInstance();
            this._newInsertTemplateCustomizerTransformInfoObjectConfig1(transformInfoInterface, document);
        }
        else if (args.length == 3) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final name : String = args[1];
            final type : String = args[2];
            super(transformInfoInterface, name, type);
        this.logUtil_InsertTemplateCustomizerTransformInfoObjectConfig = LogUtil.getInstance();
            this._newInsertTemplateCustomizerTransformInfoObjectConfig2(transformInfoInterface, name, type);
        }
    }

    private function _newInsertTemplateCustomizerTransformInfoObjectConfig0(transformInfoInterface : TransformInfoInterface) : Void {
    }

    private function _newInsertTemplateCustomizerTransformInfoObjectConfig1(transformInfoInterface : TransformInfoInterface, document : Document) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    private function _newInsertTemplateCustomizerTransformInfoObjectConfig2(transformInfoInterface : TransformInfoInterface, name : String, type : String) : Void {
        this.setDocument(this.generate(this.toXmlDoc()));
    }

    // throws Exception
    public function set(aParentViewName : String) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_InsertTemplateCustomizerTransformInfoObjectConfig.putF("Setting: " + aParentViewName, this, "set()");
        }
        var document : Document = this.toXmlDoc();
        var parentComponentsNodeList : NodeList = document.getElementsByTagName(TransformInfosData.getInstance().NAME);
        if (parentComponentsNodeList != null && parentComponentsNodeList.getLength() > 0) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_InsertTemplateCustomizerTransformInfoObjectConfig.putF("Replacing", this, "set()");
            }
            var componentNode : Node = parentComponentsNodeList.item(0).getChildNodes().item(0);
            if (componentNode != null) {
                document.removeChild(componentNode);
            }
            parentComponentsNodeList.item(0).appendChild(new TransformInfoDomNodeView(aParentViewName).toXmlNode(document));
        } else {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_InsertTemplateCustomizerTransformInfoObjectConfig.putF("Setting", this, "set()");
            }
            var objectConfigNode : Node = document.getElementsByTagName(TransformInfoObjectConfigData.getInstance().NAME).item(0);
            var parentComponentsNode : Node = document.createElement(TransformInfosData.getInstance().NAME);
            objectConfigNode.appendChild(parentComponentsNode);
            var transformInfoDomNodeView : TransformInfoDomNodeView = new TransformInfoDomNodeView(aParentViewName);
            parentComponentsNode.appendChild(transformInfoDomNodeView.toXmlNode(document));
        }
    }

}

