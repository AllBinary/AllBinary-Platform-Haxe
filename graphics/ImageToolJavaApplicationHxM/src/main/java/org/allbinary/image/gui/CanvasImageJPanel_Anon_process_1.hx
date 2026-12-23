/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.image.gui;

//import java.awt.Graphics;
//import java.awt.image.BufferedImage;
//import java.awt.image.RenderedImage;
import jre.io.File;
import jre.io.IOException;
//import javax.imageio.ImageIO;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.media.image.CanvasExpandUtil;
import org.allbinary.media.image.CanvasTrimUtil;
import org.allbinary.media.image.ImageProcessedVisitor;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.image.gui) class CanvasImageJPanel_Anon_process_1 extends Thread {
    public var jouter : CanvasImageJPanel;
    public function new(jouter : CanvasImageJPanel) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            final canvasTrimUtil : CanvasTrimUtil = CanvasTrimUtil.getInstance();
            final canvasExpandUtil : CanvasExpandUtil = CanvasExpandUtil.getInstance();
            final leftReduction : Int = jre.lang.Integer.valueOf(jouter.widthReductionTextField1.getText());
            final topReduction : Int = jre.lang.Integer.valueOf(jouter.heightReductionTextField1.getText());
            final widthReduction : Int = jre.lang.Integer.valueOf(jouter.widthReductionTextField.getText());
            final heightReduction : Int = jre.lang.Integer.valueOf(jouter.heightReductionTextField.getText());
            if (leftReduction <= 0 || topReduction <= 0 || widthReduction <= 0 || heightReduction <= 0) {
                canvasTrimUtil.process(jouter.getImageProcessorInput(), -leftReduction, -topReduction, -widthReduction, -heightReduction, jouter);
            } else {
                canvasExpandUtil.process(jouter.getImageProcessorInput(), leftReduction, topReduction, jouter);
            }
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.RUN, e);
        }
    }

}

