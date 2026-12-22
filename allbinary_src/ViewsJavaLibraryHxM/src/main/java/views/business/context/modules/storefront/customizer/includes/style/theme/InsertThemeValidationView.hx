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
package views.business.context.modules.storefront.customizer.includes.style.theme;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.logic.communication.http.request.NameSpaceRequestParams;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.visual.theme.ThemeValidation;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import views.business.context.modules.storefront.customizer.CustomizerUtil;
import views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class InsertThemeValidationView extends ThemeCustomizerView implements ValidationComponentInterface {
    public final logUtil_InsertThemeValidationView : LogUtil;
    private var requestHashMap : HashMap<Dynamic, Dynamic>;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_InsertThemeValidationView = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_InsertThemeValidationView.putF(this.commonStrings.CONSTRUCTOR, this, "started");
        }
        this.requestHashMap = new NameSpaceRequestParams(this.getPageContext()).toHashMap();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_InsertThemeValidationView.putF(this.commonStrings.CONSTRUCTOR, this, "begin loading theme");
        }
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
            var isValid : Null<Bool> = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil_InsertThemeValidationView.putF("Started Validation", this, this.commonStrings.IS_VALID);
            }
            var themeValidation : ThemeValidation = new ThemeValidation(this.getTransformInfoInterface(), this.requestHashMap);
            if (themeValidation.isValid() == false) {
                isValid = false;
            }
            this.validationInterface = themeValidation.getCssStyleValidation();
            isValid = this.validationInterface.isValid();
            if (isValid == true) {
                CustomizerUtil.getInstance().insert(this.getTransformInfoInterface(), (cast this.validationInterface : DomNodeInterface));
            }
            return isValid;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_InsertThemeValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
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
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_InsertThemeValidationView.put("Failed to generate validation error info", this, "validationInfo()", e);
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
        try {
            return StoreCustomizerComponentUtil.getInstance().generate(this.abeClientInformation, this.getTransformInfoInterface());
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)) {
                this.logUtil_InsertThemeValidationView.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
        }
    }

    // throws Exception
    public override function getTransformInfoInterface() : TransformInfoInterface {
        return super.getTransformInfoInterface();
    }

}

