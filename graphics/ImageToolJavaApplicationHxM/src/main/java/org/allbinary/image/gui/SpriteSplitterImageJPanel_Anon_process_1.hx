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
import org.allbinary.media.image.ImageProcessedVisitor;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.media.image.SpriteSplitterUtil;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.DefaultComboBoxModel;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JComboBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

@:allow(org.allbinary.image.gui) class SpriteSplitterImageJPanel_Anon_process_1 extends Thread {
    public var jouter : SpriteSplitterImageJPanel;
    public function new(jouter : SpriteSplitterImageJPanel) {
        super();
        this.jouter = jouter;
    }

    public override function run() : Void {
        final logUtil : LogUtil = LogUtil.getInstance();
        try {
            final spriteSplitterUtil : SpriteSplitterUtil = SpriteSplitterUtil.getInstance();
            final spriteType : String = (cast jouter.spriteTypeJComboBox.getSelectedItem() : String);
            final totalFrames : Null<Int> = Std.parseInt((cast jouter.totalFramesJComboBox.getSelectedItem() : String));
            final totalAnimations : Null<Int> = Std.parseInt((cast jouter.totalAnimationsJComboBox.getSelectedItem() : String));
            final widthReduction : Int = jre.lang.Integer.valueOf(jouter.widthReductionTextField.getText());
            final heightReduction : Int = jre.lang.Integer.valueOf(jouter.heightReductionTextField.getText());
            final increaseWidth : Int = jre.lang.Integer.valueOf(jouter.increaseWidthTextField.getText());
            final increaseHeight : Int = jre.lang.Integer.valueOf(jouter.increaseHeightTextField.getText());
            spriteSplitterUtil.process(jouter.getImageProcessorInput(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, jouter);
        } catch (e : haxe.Exception) {
            logUtil.put(jouter.commonStrings.EXCEPTION, this, jouter.commonStrings.RUN, e);
        }
    }

}

