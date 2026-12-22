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
package views.business.context.modules.storefront.customizer.bodies.generic.title;

import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import views.business.context.modules.storefront.customizer.CustomizerUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
import views.ValidationOnlyTempUtil;

class NewTitleBodyValidationView extends TitleBodyCustomizerView implements ValidationComponentInterface {
    public final logUtil_NewTitleBodyValidationView : LogUtil;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_NewTitleBodyValidationView = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_NewTitleBodyValidationView.putF("View Name: " + transformInfoInterface.getName(), this, "NewTitleBodyValidationView()");
        }
        this.titleBody = new TitleBodyValidation();
    }

    // throws Exception
    public override function toXmlDoc() : Document {
        return null;
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_NewTitleBodyValidationView.putF("View Name: " + this.getTransformInfoInterface().getName(), this, this.commonStrings.IS_VALID);
            }
            {
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), (cast this.titleBody : DomNodeInterface));
            }
            return true;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_NewTitleBodyValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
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
            stringBuffer.append(this.titleBody.validationInfo());
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_NewTitleBodyValidationView.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
        }
    }

    public function toValidationInfoDoc() : Document {
        return null;
    }

    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    // throws Exception
    public override function view_() : String {
        return ValidationOnlyTempUtil.getInstance().view(this);
    }

    // throws Exception
    public override function getTransformInfoInterface() : TransformInfoInterface {
        return super.getTransformInfoInterface();
    }

}

