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
package views.business.context.modules.storefront.customizer.template;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder;
import org.allbinary.logic.communication.http.request.RequestParams;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.validate.ValidationComponentInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.TransformFactory;
import org.allbinary.logic.visual.transform.TransformInterface;
import org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfo;
import org.allbinary.logic.visual.transform.info.TransformInfoData;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.info.TransformInfosData;
import org.allbinary.string.CommonSeps;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import views.business.context.modules.storefront.HttpStoreComponentView;
import views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig;
import views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
import views.ValidationOnlyTempUtil;

//Sets Template Type
class InsertCustomizerValidationView extends HttpStoreComponentView implements ValidationComponentInterface {
    public final logUtil_InsertCustomizerValidationView : LogUtil;
    private var viewName : String;
    public function new(transformInfoInterface : TransformInfoInterface) {
        super(transformInfoInterface);
        this.logUtil_InsertCustomizerValidationView = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_InsertCustomizerValidationView.putF("View Name: " + transformInfoInterface.getName(), this, this.commonStrings.CONSTRUCTOR);
        }
        var requestHashMap : HashMap<Dynamic, Dynamic> = new RequestParams(this.getPageContext()).toHashMap();
        this.viewName = (cast requestHashMap.get(TransformInfoData.getInstance().NAME) : String);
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
                this.logUtil_InsertCustomizerValidationView.putF("Started Validation", this, this.commonStrings.IS_VALID);
            }
            var isValid : Null<Bool> = true;
            if (StringValidationUtil.getInstance().isEmpty(this.viewName)) {
                isValid = false;
            } else {
                var objectConfig : NoTemplateTransformInfoObjectConfig = new NoTemplateTransformInfoObjectConfig(this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc());
                final componentVector : BasicArrayList = objectConfig.getGroupTransforms();
                final size : Int = componentVector.size();
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                    var stringBuffer : StringMaker = new StringMaker();
                    stringBuffer.append("Pointing ");
                    stringBuffer.appendint(componentVector.size());
                    stringBuffer.append(" Components");
                    this.logUtil_InsertCustomizerValidationView.putF(Std.string(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                for (index in 0...size) {
                    var transformInfo : TransformInfo = (cast componentVector.get(index) : TransformInfo);
                    var transformInfoName : String = transformInfo.getName();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                        this.logUtil_InsertCustomizerValidationView.putF("Setting Template Component with ViewName: " + transformInfoName, this, this.commonStrings.IS_VALID);
                    }
                    var componentInterface : TransformInterface = TransformFactory.getInstance().getInstanceFor(this.abeClientInformation, transformInfoName, this.getTransformInfoInterface());
                    var templateViewObjectConfig : InsertTemplateCustomizerTransformInfoObjectConfig = new InsertTemplateCustomizerTransformInfoObjectConfig(componentInterface.getTransformInfoInterface(), componentInterface.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc());
                    var storeName : String = this.getTransformInfoInterface().getStoreName();
                    var endIndex : Int = jre.lang.JavaNumber.toInt(this.viewName.indexOf(storeName) + storeName.length);
                    var storePrepend : String = this.viewName.substring(0, endIndex);
                    var viewNamePostfix : String = this.viewName.substring(endIndex, this.viewName.length);
                    var newViewNameStringBuffer : StringMaker = new StringMaker();
                    newViewNameStringBuffer.append(storePrepend);
                    var commonSeps : CommonSeps = CommonSeps.getInstance();
                    var transformInfosData : TransformInfosData = TransformInfosData.getInstance();
                    if (transformInfoName.indexOf(jre.lang.JavaString.text(transformInfosData.SMALL_PREVIEW)) >= 0) {
                        newViewNameStringBuffer.append(commonSeps.SPACE);
                        newViewNameStringBuffer.append(transformInfosData.SMALL_PREVIEW);
                    } else if (transformInfoName.indexOf(jre.lang.JavaString.text(transformInfosData.PREVIEW)) >= 0) {
                        newViewNameStringBuffer.append(commonSeps.SPACE);
                        newViewNameStringBuffer.append(transformInfosData.PREVIEW);
                    }
                    newViewNameStringBuffer.append(commonSeps.SPACE);
                    newViewNameStringBuffer.append(viewNamePostfix);
                    if (transformInfoName.indexOf(jre.lang.JavaString.text(GeneratorTransformInfoData.NAME)) >= 0) {
                        newViewNameStringBuffer.append(commonSeps.SPACE);
                        newViewNameStringBuffer.append(GeneratorTransformInfoData.NAME);
                    }
                    final newViewName : String = Std.string(newViewNameStringBuffer);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                        var stringBuffer : StringMaker = new StringMaker();
                        stringBuffer.append("Template Component: ");
                        stringBuffer.append(transformInfoName);
                        stringBuffer.append("\n Now Pointing To View Name: ");
                        stringBuffer.append(newViewName);
                        this.logUtil_InsertCustomizerValidationView.putF(Std.string(stringBuffer), this, this.commonStrings.IS_VALID);
                    }
                    templateViewObjectConfig.set(newViewName);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                        var stringBuffer : StringMaker = new StringMaker();
                        stringBuffer.append("Template Component: ");
                        stringBuffer.append(transformInfoName);
                        stringBuffer.append("\n with ObjectConfig: ");
                        stringBuffer.append(Std.string(templateViewObjectConfig));
                        this.logUtil_InsertCustomizerValidationView.putF(Std.string(stringBuffer), this, this.commonStrings.IS_VALID);
                    }
                    componentInterface.getTransformInfoInterface().setObjectConfigInterface(templateViewObjectConfig);
                    var updatedTransformInfoHashMap : HashMap<Dynamic, Dynamic> = componentInterface.getTransformInfoInterface().toHashMap();
                    TransformInfoEntityBuilder.getInstance().update(updatedTransformInfoHashMap);
                }
            }
            return isValid;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_InsertCustomizerValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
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
            stringBuffer.append("Error: Template Name Is Empty.");
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil_InsertCustomizerValidationView.put("Failed to generate validation error info", this, "validationInfo()", e);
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

