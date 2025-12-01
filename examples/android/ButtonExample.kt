package com.example.designtokens

import android.os.Bundle
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import androidx.appcompat.app.AppCompatActivity
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import com.designtokens.DesignTokens

/**
 * ButtonExample.kt
 * Design Tokens Usage Example for Android
 * 
 * This file demonstrates how to use generated design tokens in Android applications
 * Both traditional View system and Jetpack Compose examples are included
 */

// MARK: - Traditional Android View Example

class ButtonExampleActivity : AppCompatActivity() {
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Create root layout
        val rootLayout = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
            )
            setPadding(
                DesignTokens.Spacing.lg.value.toInt(),
                DesignTokens.Spacing.lg.value.toInt(),
                DesignTokens.Spacing.lg.value.toInt(),
                DesignTokens.Spacing.lg.value.toInt()
            )
            setBackgroundColor(DesignTokens.Colors.Background.primary)
        }
        
        // Create primary button using design tokens
        val primaryButton = Button(this).apply {
            text = "Primary Button"
            
            // Apply component tokens
            setBackgroundColor(DesignTokens.Components.Button.Primary.background)
            setTextColor(DesignTokens.Components.Button.Primary.textColor)
            
            setPadding(
                DesignTokens.Components.Button.Primary.paddingHorizontal.value.toInt(),
                DesignTokens.Components.Button.Primary.paddingVertical.value.toInt(),
                DesignTokens.Components.Button.Primary.paddingHorizontal.value.toInt(),
                DesignTokens.Components.Button.Primary.paddingVertical.value.toInt()
            )
            
            // Note: In real app, you would set corner radius using background drawable
            textSize = DesignTokens.Components.Button.Primary.fontSize.value
        }
        
        // Create secondary button
        val secondaryButton = Button(this).apply {
            text = "Secondary Button"
            
            setBackgroundColor(DesignTokens.Components.Button.Secondary.background)
            setTextColor(DesignTokens.Components.Button.Secondary.textColor)
            
            setPadding(
                DesignTokens.Components.Button.Secondary.paddingHorizontal.value.toInt(),
                DesignTokens.Components.Button.Secondary.paddingVertical.value.toInt(),
                DesignTokens.Components.Button.Secondary.paddingHorizontal.value.toInt(),
                DesignTokens.Components.Button.Secondary.paddingVertical.value.toInt()
            )
        }
        
        // Add buttons to layout
        rootLayout.addView(primaryButton)
        rootLayout.addView(secondaryButton)
        
        setContentView(rootLayout)
    }
}

// MARK: - Jetpack Compose Example (Recommended)

@Composable
fun ButtonExampleScreen() {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(Color(DesignTokens.Colors.Background.secondary))
            .padding(DesignTokens.Spacing.lg)
    ) {
        // Primary Button using design tokens
        PrimaryButton(
            text = "Primary Button",
            onClick = { /* Handle click */ }
        )
        
        Spacer(modifier = Modifier.height(DesignTokens.Spacing.md))
        
        // Secondary Button using design tokens
        SecondaryButton(
            text = "Secondary Button",
            onClick = { /* Handle click */ }
        )
        
        Spacer(modifier = Modifier.height(DesignTokens.Spacing.xl))
        
        // Card example
        DesignTokenCard {
            Column(
                modifier = Modifier.padding(DesignTokens.Components.Card.padding)
            ) {
                Text(
                    text = "Card Title",
                    fontSize = DesignTokens.Typography.fontSizeXl,
                    fontWeight = FontWeight.Bold,
                    color = Color(DesignTokens.Colors.Text.primary)
                )
                
                Spacer(modifier = Modifier.height(DesignTokens.Spacing.sm))
                
                Text(
                    text = "This is a card using design tokens for consistent styling across the app.",
                    fontSize = DesignTokens.Typography.fontSizeMd,
                    color = Color(DesignTokens.Colors.Text.secondary)
                )
            }
        }
    }
}

// Reusable Primary Button Component
@Composable
fun PrimaryButton(
    text: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true
) {
    Button(
        onClick = onClick,
        enabled = enabled,
        modifier = modifier.fillMaxWidth(),
        colors = ButtonDefaults.buttonColors(
            backgroundColor = Color(DesignTokens.Components.Button.Primary.background),
            contentColor = Color(DesignTokens.Components.Button.Primary.textColor),
            disabledBackgroundColor = Color(DesignTokens.Colors.Text.disabled),
            disabledContentColor = Color(DesignTokens.Colors.Text.secondary)
        ),
        shape = RoundedCornerShape(DesignTokens.Components.Button.Primary.borderRadius),
        contentPadding = PaddingValues(
            horizontal = DesignTokens.Components.Button.Primary.paddingHorizontal,
            vertical = DesignTokens.Components.Button.Primary.paddingVertical
        ),
        elevation = ButtonDefaults.elevation(
            defaultElevation = 2.dp,
            pressedElevation = 4.dp,
            disabledElevation = 0.dp
        )
    ) {
        Text(
            text = text,
            fontSize = DesignTokens.Components.Button.Primary.fontSize,
            fontWeight = FontWeight(DesignTokens.Components.Button.Primary.fontWeight.value.toInt())
        )
    }
}

// Reusable Secondary Button Component
@Composable
fun SecondaryButton(
    text: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true
) {
    OutlinedButton(
        onClick = onClick,
        enabled = enabled,
        modifier = modifier.fillMaxWidth(),
        colors = ButtonDefaults.outlinedButtonColors(
            backgroundColor = Color(DesignTokens.Components.Button.Secondary.background),
            contentColor = Color(DesignTokens.Components.Button.Secondary.textColor)
        ),
        shape = RoundedCornerShape(DesignTokens.Components.Button.Secondary.borderRadius),
        border = BorderStroke(
            width = DesignTokens.Components.Button.Secondary.borderWidth,
            color = Color(DesignTokens.Components.Button.Secondary.borderColor)
        ),
        contentPadding = PaddingValues(
            horizontal = DesignTokens.Components.Button.Secondary.paddingHorizontal,
            vertical = DesignTokens.Components.Button.Secondary.paddingVertical
        )
    ) {
        Text(
            text = text,
            fontSize = DesignTokens.Components.Button.Secondary.fontSize,
            fontWeight = FontWeight(DesignTokens.Components.Button.Secondary.fontWeight.value.toInt())
        )
    }
}

// Reusable Card Component
@Composable
fun DesignTokenCard(
    modifier: Modifier = Modifier,
    content: @Composable () -> Unit
) {
    Card(
        modifier = modifier
            .fillMaxWidth()
            .shadow(
                elevation = DesignTokens.Components.Card.shadowRadius,
                shape = RoundedCornerShape(DesignTokens.Components.Card.borderRadius)
            ),
        shape = RoundedCornerShape(DesignTokens.Components.Card.borderRadius),
        backgroundColor = Color(DesignTokens.Components.Card.background),
        border = BorderStroke(
            width = DesignTokens.Components.Card.borderWidth,
            color = Color(DesignTokens.Components.Card.borderColor)
        ),
        elevation = 0.dp // Using shadow modifier instead
    ) {
        content()
    }
}

// List Item Example
@Composable
fun ListItemExample(
    title: String,
    subtitle: String,
    onClick: () -> Unit
) {
    Surface(
        modifier = Modifier
            .fillMaxWidth()
            .height(56.dp),
        color = Color(DesignTokens.Colors.Background.primary)
    ) {
        Row(
            modifier = Modifier
                .fillMaxSize()
                .padding(
                    horizontal = DesignTokens.Spacing.lg,
                    vertical = DesignTokens.Spacing.md
                )
        ) {
            Column {
                Text(
                    text = title,
                    fontSize = DesignTokens.Typography.fontSizeMd,
                    fontWeight = FontWeight.Medium,
                    color = Color(DesignTokens.Colors.Text.primary)
                )
                
                Text(
                    text = subtitle,
                    fontSize = DesignTokens.Typography.fontSizeSm,
                    color = Color(DesignTokens.Colors.Text.secondary)
                )
            }
        }
    }
}

// Theme Extension using Design Tokens
@Composable
fun DesignTokenTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colors = lightColors(
            primary = Color(DesignTokens.Colors.Brand.primary),
            primaryVariant = Color(DesignTokens.Colors.Brand.primaryDark),
            secondary = Color(DesignTokens.Colors.Brand.secondary),
            background = Color(DesignTokens.Colors.Background.primary),
            surface = Color(DesignTokens.Colors.Background.secondary),
            error = Color(DesignTokens.Colors.Status.error),
            onPrimary = Color(DesignTokens.Colors.Text.inverse),
            onSecondary = Color(DesignTokens.Colors.Text.inverse),
            onBackground = Color(DesignTokens.Colors.Text.primary),
            onSurface = Color(DesignTokens.Colors.Text.primary),
            onError = Color(DesignTokens.Colors.Text.inverse)
        ),
        typography = Typography(
            h1 = androidx.compose.ui.text.TextStyle(
                fontSize = DesignTokens.Typography.fontSizeXxxl,
                fontWeight = FontWeight.Bold
            ),
            h2 = androidx.compose.ui.text.TextStyle(
                fontSize = DesignTokens.Typography.fontSizeXxl,
                fontWeight = FontWeight.Bold
            ),
            body1 = androidx.compose.ui.text.TextStyle(
                fontSize = DesignTokens.Typography.fontSizeMd,
                fontWeight = FontWeight.Normal
            ),
            body2 = androidx.compose.ui.text.TextStyle(
                fontSize = DesignTokens.Typography.fontSizeSm,
                fontWeight = FontWeight.Normal
            ),
            caption = androidx.compose.ui.text.TextStyle(
                fontSize = DesignTokens.Typography.fontSizeXs,
                fontWeight = FontWeight.Normal
            )
        ),
        shapes = Shapes(
            small = RoundedCornerShape(DesignTokens.BorderRadius.sm),
            medium = RoundedCornerShape(DesignTokens.BorderRadius.md),
            large = RoundedCornerShape(DesignTokens.BorderRadius.lg)
        ),
        content = content
    )
}

// Preview
@Preview(showBackground = true)
@Composable
fun PreviewButtonExample() {
    DesignTokenTheme {
        ButtonExampleScreen()
    }
}

