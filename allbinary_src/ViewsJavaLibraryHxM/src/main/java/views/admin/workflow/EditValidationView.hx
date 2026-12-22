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
package views.admin.workflow;

import org.allbinary.data.tables.workflow.WorkFlowEntityFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.control.workflow.WorkFlowData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class EditValidationView extends WorkFlowView implements ValidationComponentInterface {
    public final logUtil_EditValidationView : LogUtil;
    private var workFlowName : String;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_EditValidationView = LogUtil.getInstance();
        var httpTransformInfoInterface : TransformInfoHttpInterface = (cast this.getTransformInfoInterface() : TransformInfoHttpInterface);
        this.workFlowName = httpTransformInfoInterface.getPageContext().getRequest().getParameter(WorkFlowData.getInstance().NAME);
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        try {
            if (this.workFlowName == null) {
                return false;
            }
            if (WorkFlowEntityFactory.getInstance().create2().get(this.workFlowName, this.getTransformInfoInterface().getStoreName()) == null) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_EditValidationView.putF("WorkFlow does not exist.", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            return true;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_EditValidationView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    public function validationInfo_() : String {
        try {
            var stringBuffer : StringMaker = new StringMaker();
            if (this.workFlowName == null) {
                stringBuffer.append("WorkFlow name is invalid<br />");
            }
            if (WorkFlowEntityFactory.getInstance().create2().get(this.workFlowName, this.getTransformInfoInterface().getStoreName()) == null) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    this.logUtil_EditValidationView.putF("WorkFlow does not exist.", this, "validationInfo()");
                }
                stringBuffer.append("WorkFlow does not exist<br />");
            }
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_EditValidationView.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
    }

    public function toValidationInfoDoc() : Document {
        return null;
    }

    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    // throws Exception
    public override function getTransformInfoInterface() : TransformInfoInterface {
        return super.getTransformInfoInterface();
    }

}

