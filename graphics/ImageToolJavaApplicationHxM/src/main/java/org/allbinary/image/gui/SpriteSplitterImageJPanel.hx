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

@:allow(org.allbinary.image.gui) class SpriteSplitterImageJPanel extends JPanel implements ImageProcessedVisitor {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final commonSeps : CommonSeps;
    private final imageStrings : ImageStrings;
    private var imageProcessorInput : ImageProcessorInput;
    private var result : BufferedImage = null;
    public function new(imageProcessorInput : ImageProcessorInput) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.commonSeps = CommonSeps.getInstance();
        this.imageStrings = ImageStrings.getInstance();
        initComponents();
        this.imageProcessorInput = imageProcessorInput;
    }

    public function process() : Void {
        new SpriteSplitterImageJPanel_Anon_process_1(this).start();
    }

    private function initComponents() : Void {
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.widthReductionTextField = new JTextField();
        this.jLabel5 = new JLabel();
        this.jPanel1 = new SSIJP_Anon_initComponents_1_0x24e0e(this);
        this.jLabel4 = new JLabel();
        this.jLabel6 = new JLabel();
        this.heightReductionTextField = new JTextField();
        this.generateJButton = new JButton();
        this.jPanel2 = new JPanel();
        this.jLabel1 = new JLabel();
        this.totalFramesJComboBox = new JComboBox();
        final size : Int = 70;
        final animationStringArray2 : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size - 1) null]);
        for (index in 1...size) {
            animationStringArray2[index - 1] = Std.string(index);
        }
        this.totalFramesJComboBox.setModel(new DefaultComboBoxModel(animationStringArray2));
        this.jLabel2 = new JLabel();
        this.totalAnimationsJComboBox = new JComboBox();
        final animationStringArray : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size - 1) null]);
        for (index in 1...size) {
            animationStringArray[index - 1] = Std.string(index);
        }
        this.totalAnimationsJComboBox.setModel(new DefaultComboBoxModel(animationStringArray));
        this.jLabel3 = new JLabel();
        this.spriteTypeJComboBox = new JComboBox();
        this.spriteTypeJComboBox.setModel(new DefaultComboBoxModel(haxe.ds.Vector.fromArrayCopy(([SpriteSplitterUtil.getInstance().DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_ANIMATIONS, SpriteSplitterUtil.getInstance().HORIZONTAL_SPRITE] : Array<String>))));
        jLabel7 = new JLabel();
        this.increaseWidthTextField = new JTextField();
        this.jLabel8 = new JLabel();
        this.increaseHeightTextField = new JTextField();
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        this.writeOverOriginalJCheckBox.addActionListener(new SSIJP_Anon_initComponents_2_1u32c0k(this));
        this.widthReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.widthReductionTextField.addActionListener(new SSIJP_Anon_initComponents_3_16hzj5u(this));
        this.jLabel5.setText("Less Width:");
        this.jLabel4.setText("Results:");
        var jPanel1Layout : GroupLayout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(jLabel4).addGap(0, 0, Short.MAX_VALUE)));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(jLabel4).addGap(0, 184, Short.MAX_VALUE)));
        this.jLabel6.setText("Less Height:");
        this.heightReductionTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new SSIJP_Anon_initComponents_4_0210qxt(this));
        this.jLabel1.setText("Row Total:");
        this.totalFramesJComboBox.setSelectedIndex(1);
        this.totalFramesJComboBox.addActionListener(new SSIJP_Anon_initComponents_5_0v5k0s7(this));
        this.jLabel2.setText("Column Total :");
        this.totalAnimationsJComboBox.setSelectedIndex(3);
        this.totalAnimationsJComboBox.addActionListener(new SSIJP_Anon_initComponents_6_1spwsb1(this));
        this.jLabel3.setText("Type:");
        this.spriteTypeJComboBox.addActionListener(new SSIJP_Anon_initComponents_7_17wycpn(this));
        var jPanel2Layout : GroupLayout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, jPanel2Layout.createSequentialGroup().addContainerGap().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, 48, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel2).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, 39, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel3).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, 172, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel2Layout.createSequentialGroup().addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup(jPanel2Layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel2).addComponent(totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel3).addComponent(spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))));
        this.jLabel7.setText("More Width:");
        this.increaseWidthTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        this.increaseWidthTextField.addActionListener(new SSIJP_Anon_initComponents_8_045keve(this));
        this.jLabel8.setText("More Height:");
        this.increaseHeightTextField.setText(CommonPhoneStrings.getInstance().ZERO);
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jPanel2, GroupLayout.PREFERRED_SIZE, 415, Short.MAX_VALUE).addGap(78, 78, 78)).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(generateJButton)).addGroup(layout.createSequentialGroup().addComponent(jLabel5).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel6).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel7).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel8).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(increaseHeightTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE))).addGap(0, 0, Short.MAX_VALUE))).addContainerGap()));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel7).addComponent(increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(jLabel8).addComponent(increaseHeightTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel5).addComponent(widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent(jLabel6).addComponent(heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(writeOverOriginalJCheckBox).addComponent(generateJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
    }

    private function writeOverOriginalJCheckBoxActionPerformed(evt : ActionEvent) : Void {
    }

    private function generateJButtonActionPerformed(evt : ActionEvent) : Void {
        this.process();
    }

    private function spriteTypeJComboBoxActionPerformed(evt : ActionEvent) : Void {
        final spriteSplitterUtil : SpriteSplitterUtil = SpriteSplitterUtil.getInstance();
        this.jLabel1.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex()]);
        this.jLabel2.setText(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex() + 1]);
    }

    private function totalAnimationsJComboBoxActionPerformed(evt : ActionEvent) : Void {
    }

    private function totalFramesJComboBoxActionPerformed(evt : ActionEvent) : Void {
    }

    private function widthReductionTextFieldActionPerformed(evt : ActionEvent) : Void {
    }

    private function increaseWidthTextFieldActionPerformed(evt : ActionEvent) : Void {
    }

    private var generateJButton : JButton = null;
    private var heightReductionTextField : JTextField = null;
    private var increaseHeightTextField : JTextField = null;
    private var increaseWidthTextField : JTextField = null;
    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var jLabel3 : JLabel = null;
    private var jLabel4 : JLabel = null;
    private var jLabel5 : JLabel = null;
    private var jLabel6 : JLabel = null;
    private var jLabel7 : JLabel = null;
    private var jLabel8 : JLabel = null;
    private var jPanel1 : JPanel = null;
    private var jPanel2 : JPanel = null;
    private var spriteTypeJComboBox : JComboBox<String> = null;
    private var totalAnimationsJComboBox : JComboBox<String> = null;
    private var totalFramesJComboBox : JComboBox<String> = null;
    private var widthReductionTextField : JTextField = null;
    private var writeOverOriginalJCheckBox : JCheckBox = null;
    public function getImageProcessorInput() : ImageProcessorInput {
        return this.imageProcessorInput;
    }

    public function setImageProcessorInput(imageProcessorInput : ImageProcessorInput) : Void {
        this.imageProcessorInput = imageProcessorInput;
    }

    // throws IOException
    public override function visit(generatedBufferedImage : BufferedImage, name : String, index : Int) : Void {
        this.logUtil.putF(this.commonStrings.VISIT, this, this.commonStrings.VISIT);
        this.result = generatedBufferedImage;
        this.getParent().repaint();
        var file : File = this.imageProcessorInput.getFiles()[index];
        if (!this.writeOverOriginalJCheckBox.isSelected()) {
            var filePath : String = file.getAbsolutePath();
            final extensionIndex : Int = filePath.indexOf(jre.lang.JavaString.text(this.imageStrings.PNG_EXTENSION));
            filePath = Std.string(new StringMaker().append(filePath.substring(0, extensionIndex)).append(this.commonSeps.UNDERSCORE).append(name).append(this.imageStrings.PNG_EXTENSION));
            file = new File(filePath);
        }
        final isWritten : Bool = ImageIO.write((cast this.result : RenderedImage), imageStrings.PNG, file);
        this.logUtil.putF(Std.string(new StringMaker().append("File: ").append(StringUtil.getInstance().toString(file)).append(" Wrote: ").appendboolean(isWritten)), this, this.commonStrings.RUN);
    }

}

