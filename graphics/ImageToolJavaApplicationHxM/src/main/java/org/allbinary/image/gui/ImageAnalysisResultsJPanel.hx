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
package org.allbinary.image.gui;

import org.allbinary.media.image.analysis.ImageAnalysisResults;
import org.allbinary.media.image.analysis.ImageColorRangeResults;
import org.allbinary.media.image.analysis.ImageColorResults;
import org.allbinary.string.CommonPhoneStrings;
//import javax.swing.DefaultComboBoxModel;
//import javax.swing.GroupLayout;
//import javax.swing.JComboBox;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;

class ImageAnalysisResultsJPanel extends JPanel {
    public function new(imageAnalysisResultsArray : haxe.ds.Vector<ImageAnalysisResults>) {
        super();
        this.initComponents();
        final imageAnalysisResults : ImageAnalysisResults = imageAnalysisResultsArray[0];
        this.updateImageColorRangeResults(imageAnalysisResults);
    }

    private function initComponents() : Void {
        this.jLabel1 = new JLabel();
        this.jLabel2 = new JLabel();
        this.jLabel3 = new JLabel();
        this.percentMatchingJTextField = new JTextField();
        this.totalPixelsJTextField = new JTextField();
        this.matchingPixelsJTextField = new JTextField();
        this.jComboBox1 = new JComboBox();
        this.jLabel4 = new JLabel();
        this.jLabel5 = new JLabel();
        this.jLabel6 = new JLabel();
        this.jLabel7 = new JLabel();
        this.avgRedJTextField = new JTextField();
        this.avgGreenJTextField = new JTextField();
        this.avgBlueJTextField = new JTextField();
        this.minGreenJTextField = new JTextField();
        this.jLabel8 = new JLabel();
        this.jLabel9 = new JLabel();
        this.jLabel10 = new JLabel();
        this.minRedJTextField = new JTextField();
        this.minBlueJTextField = new JTextField();
        this.jLabel11 = new JLabel();
        this.jLabel12 = new JLabel();
        this.jLabel13 = new JLabel();
        this.maxRedJTextField = new JTextField();
        this.maxGreenJTextField = new JTextField();
        this.maxBlueJTextField = new JTextField();
        this.jLabel1.setText("Matching Pixels:");
        this.jLabel2.setText("Total Pixels:");
        this.jLabel3.setText("Percent Matching:");
        this.percentMatchingJTextField.setEditable(false);
        this.totalPixelsJTextField.setEditable(false);
        this.matchingPixelsJTextField.setEditable(false);
        this.jComboBox1.setModel(new DefaultComboBoxModel(haxe.ds.Vector.fromArrayCopy(([CommonPhoneStrings.getInstance().ONE] : Array<String>))));
        this.jComboBox1.setEnabled(false);
        this.jLabel4.setText("Image:");
        this.jLabel5.setText("Average Red:");
        this.jLabel6.setText("Average Green:");
        this.jLabel7.setText("Average Blue:");
        this.avgRedJTextField.setEditable(false);
        this.avgGreenJTextField.setEditable(false);
        this.avgBlueJTextField.setEditable(false);
        this.minGreenJTextField.setEditable(false);
        this.jLabel8.setText("Min Red:");
        this.jLabel9.setText("Min Green:");
        this.jLabel10.setText("Min Blue:");
        this.minRedJTextField.setEditable(false);
        this.minBlueJTextField.setEditable(false);
        this.jLabel11.setText("Max Red:");
        this.jLabel12.setText("Max Green:");
        this.jLabel13.setText("Max Blue:");
        this.maxRedJTextField.setEditable(false);
        this.maxGreenJTextField.setEditable(false);
        this.maxBlueJTextField.setEditable(false);
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jLabel3).addComponent(jLabel2).addComponent(jLabel1).addComponent(jLabel5).addComponent(jLabel6).addComponent(jLabel7).addComponent(jLabel4)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jComboBox1, GroupLayout.PREFERRED_SIZE, 81, GroupLayout.PREFERRED_SIZE).addComponent(avgBlueJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(avgGreenJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(avgRedJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(totalPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(percentMatchingJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent(matchingPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jLabel12).addComponent(jLabel13).addComponent(jLabel8).addComponent(jLabel9).addComponent(jLabel10).addComponent(jLabel11)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(minRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(maxGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(minGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(minBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(maxRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(maxBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)).addContainerGap(18, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel4).addComponent(jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel1).addComponent(matchingPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel8).addComponent(minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel2).addComponent(totalPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel9).addComponent(minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel3).addComponent(percentMatchingJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel10).addComponent(minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel5).addComponent(avgRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel11).addComponent(maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel6).addComponent(avgGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel12)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(jLabel7).addComponent(avgBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel13).addComponent(maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))));
    }

    private function updateImageColorRangeResults(imageAnalysisResults : ImageAnalysisResults) : Void {
        final imageColorRangeResults : ImageColorRangeResults = imageAnalysisResults.getImageColorRangeResults();
        this.matchingPixelsJTextField.setText(Std.string(imageColorRangeResults.getMatchingPixelsChecked()));
        this.totalPixelsJTextField.setText(Std.string(imageColorRangeResults.getTotalPixelsChecked()));
        this.percentMatchingJTextField.setText(Std.string(imageColorRangeResults.getPercent()));
        var imageColorResults : ImageColorResults = imageAnalysisResults.getImageColorResults();
        this.avgRedJTextField.setText(Std.string(imageColorResults.getColorAverage().getAvgRed()));
        this.avgGreenJTextField.setText(Std.string(imageColorResults.getColorAverage().getAvgGreen()));
        this.avgBlueJTextField.setText(Std.string(imageColorResults.getColorAverage().getAvgBlue()));
        this.minRedJTextField.setText(Std.string(imageColorResults.getColorRange().getMinRed()));
        this.minGreenJTextField.setText(Std.string(imageColorResults.getColorRange().getMinGreen()));
        this.minBlueJTextField.setText(Std.string(imageColorResults.getColorRange().getMinBlue()));
        this.maxRedJTextField.setText(Std.string(imageColorResults.getColorRange().getMaxRed()));
        this.maxGreenJTextField.setText(Std.string(imageColorResults.getColorRange().getMaxGreen()));
        this.maxBlueJTextField.setText(Std.string(imageColorResults.getColorRange().getMaxBlue()));
    }

    private var avgBlueJTextField : JTextField = null;
    private var avgGreenJTextField : JTextField = null;
    private var avgRedJTextField : JTextField = null;
    private var jComboBox1 : JComboBox = null;
    private var jLabel1 : JLabel = null;
    private var jLabel10 : JLabel = null;
    private var jLabel11 : JLabel = null;
    private var jLabel12 : JLabel = null;
    private var jLabel13 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var jLabel3 : JLabel = null;
    private var jLabel4 : JLabel = null;
    private var jLabel5 : JLabel = null;
    private var jLabel6 : JLabel = null;
    private var jLabel7 : JLabel = null;
    private var jLabel8 : JLabel = null;
    private var jLabel9 : JLabel = null;
    private var matchingPixelsJTextField : JTextField = null;
    private var maxBlueJTextField : JTextField = null;
    private var maxGreenJTextField : JTextField = null;
    private var maxRedJTextField : JTextField = null;
    private var minBlueJTextField : JTextField = null;
    private var minGreenJTextField : JTextField = null;
    private var minRedJTextField : JTextField = null;
    private var percentMatchingJTextField : JTextField = null;
    private var totalPixelsJTextField : JTextField = null;
}

