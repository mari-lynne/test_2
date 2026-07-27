# Read in data for later:
in_dir = "C:/Users/mjohnso5/Downloads"
other_causes <- read.csv(file = file.path(in_dir, "other_causes.csv"), stringsAsFactors = T)
str(other_causes)

# For Loops ------------------------------------------------------------------


# Basic Structure
for(variable in vector) {
  Perform function on variable
}

# Examples
chr_vec <- c("a", "b", "d", "geese")

for (i in chr_vec) {
  print(i)
}

for (i in chr_vec) {
  print(i)
}

# So iteration 1 (i = 1) prints a
#    iteration 2 (i = 2) prints b

num_vec <- 1:10

for (i in (1:10)) {
  print(i)
}

# Basic example structured:
# Step 1: Define vector to loop over

num_vec <- (1:10)

# 2) Write loop

for (i in num_vec) {
  print(i *10)
}


# Q) Write a loop squaring the values the enteric_deaths_pct column

# Tips: Think what is the vector you need, how can you subset that from data frame.
# Then what operation do you want to perform. 

 vec <-  other_causes$enteric_deaths_pct
 

 for (i in vec) {
  print(i ^ 3)
}




### Save new values --------------------------------------------------------


# R2 Example - save results into vector ####

# Calculate the R^2 values from a vector containing Pearson R coeficients
# Save the output of the loop in a new vector

# Step 1:
# Create vector to loop over - (Dummy R values)
# Create empty vector to save output of loop to 

R_values <- c(0.8, 0.2, 0.53, 0.64, 0.5) # Input data

 length(R_values)

 
output_R2 <- numeric(length(R_values)) # character() etc. # Dimensions have to match

output_R2

# Step 2: Write loop
for (i in R_values) {
  output_R2 <- (i ^2)
}

# Check Results
output_R2


# Problem: the loop works but the output is only saving the last calculation
# We need to index our input and output vectors so we can keep track of what row the loop is at-- Then the results can be saved to the corresponding place in the output vector

# Solution: create a index to subset our input and output objects respectively
# Use seq_along function to create an index

seq_along(R_values)
seq_along(num_vec)
seq_along(chr_vec)

# Subsetting reminder

chr_vec[2] # 4th element of vector

# Lists subsetting 
test_list <- list(other_causes, num_vec, chr_vec)

test_list[[2]] # 3rd element of list


# REDO R2 example:

# Step 2: Write loop
for (i in seq_along(R_values)) { #for every element in vector R_values, perform function
  output_R2[i] <- R_values[i] ^ 2 
}

output_R2 

# The first iteration of the loop (first row) would be 0.8^2, this is also saved in the first row of our output vector #The next iteration would be 0.2^2 and so on...

## Part 2 ----------------------------------------------------------------------


### Prep data for plot loop  ---------------------------------------------------

library(dplyr)
library(ggplot2)
library(ggpubr)
str(other_causes)

# Plot loops -------------------------------------------------------------------

# Basic plot loop structure:

for(every variable i in dataframe) { # Loop through variables in DF to plot
  plt <- plot variable i against y # Plot parameters and save plot output as object
  print(plt) # Print plot output to screen
}


# Translate to code :)

# Step 1: Define vector of column names to iterate the for loop over ##
# We can get a list of variable names to loop over from colnames

#Select  data from dataframe
cols <- other_causes %>% select(contains("num")) # use helper functions

# Use names or colnames
col_names <- colnames(cols)
col_names

# Step 2:

# Think of x and y variables/type of plot
# x = enteric deaths, y = other columns in vector
# Then save the static variable as a vector
x_var <- other_causes$enteric_deaths_num

# 2b) 
# I like to write out basic plot code first (no loop) to prep my code
ggplot(other_causes, aes(x=x_var, y=malaria_number, color = location)) +
  geom_point() # or facet_wrap


# Step 3: 

# Put code together in loop 

# Needs the for statement (), and the function code {}

for (i in col_names){
  plot <- ggplot(other_causes, aes(x=.data[["enteric_deaths_num"]], y=.data[[i]], color = location)) + geom_point()
  print(plot) # print output after each iteration
  Sys.sleep(2)
}


# Tidy plot and add regression + correlation

west <- filter(other_causes, location == "Western Sub-Saharan Africa")

for (i in col_names){
  plot <- ggplot(west, aes(x=.data[["enteric_deaths_num"]], y=.data[[i]], color = year)) + geom_point() +
    stat_cor(method = "pearson") +theme_bw()   + 
    geom_smooth(method=lm, alpha=0.25, color="black", fill="darkgreen")
  print(plot) 
  Sys.sleep(2)
}


# TASK: Create a for loop that would plot the percentage of enteric deaths against the percentage of other causes in the data frame.

col_names <- colnames(select(other_causes, ends_with("percent")))
col_names

for (i in col_names){
  plt <- ggplot(other_causes, aes(x=.data[["enteric_deaths_pct"]], y=.data[[i]],color = year)) + geom_point() +
    stat_cor(method = "pearson") + theme_bw()+
    geom_smooth(method=lm, alpha=0.4, color="black", fill = "purple")
  print(plt)
  Sys.sleep(2)
}

# Other Useful for loops ####

# Loop over files ####

# Get vector containing names of files to loop over
setwd("C:/Users/mjohnso5/Documents/teaching/data")

data_files <- list.files("C:/Users/mjohnso5/Documents/teaching/data", pattern = "*.csv")

data_files

# Read csv files
for(i in seq_along(data_files)) {                              
  assign(paste0("data_frame", i), #pastes 'data' + row index i as file name to <- assign
         read.csv2(paste0(data_files[i])))# pastes each filename to the read.csv function,                                         subsetted by index
}


# IF ELSE LOOPS ----------------------------------------------------------------

# Can be useful to recode data for example if a value is greater than x make a new variable or recode it. 

# Copy data to keep it safe
df <- other_causes

# Create an empty vector to store results
malaria_burden <- character(nrow(df)) # length(df$malaria_burden)

# Loop over each row
for (i in seq_along(df)) {  # same as seq_along
  if (df$malaria_number[i] > 10000) {
    malaria_burden[i] <- "High"
  } else {
    malaria_burden[i] <- "Low"
  }
}

for (i in seq_along(df)) {
  if (df$malaria_number[i] >1000) {
    
  }
}

head(malaria_burden)

# Add to data frame
df$malaria_burden <- malaria_burden

# Check result
head(df[, c("malaria_number", "malaria_burden")])



# Note: for this sort of problem I actually like to use the ifelse function with mutate
# But now you understand what the ifelse function is doing to your data - it is iterating through every row, like in a loop, checking IF a statement is true, and then performing a function (in this case mutate), based on the condition

df <- other_causes %>%
  mutate(
    malaria_burden = ifelse(
      malaria_number > 10000,  # condition
      "High",                  # value if TRUE
      "Low"                    # value if FALSE
    )
  )

saveRDS(data_frame1, file = "test.rds")

rm(cols)
save.image(file = "test.RData")

# Answers ----------------------------------------------------------------------

test_vec <- head(other_causes$enteric_deaths_num)

for (i in test_vec) {
  print(i ^ 2)
}
