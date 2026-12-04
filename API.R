
library(tidymodels)
skill_means <- readRDS("skill_means.rds")
model <- readRDS("final_model.rds")

#* Project information
#* @get /info
function() {
  list(
    name = "Jingyi Zuo",
    report = "https://github.com/jingyiechozuo/final_project/blob/main/model_selection.html"
  )
  
#* @get /readme
function() {
  "This is the API for occupation prepartion level(job zone) predication"
}

}
#* Input 12 skill scores
#* @param social_perceptiveness skill score
#* @param instructing skill score
#* @param coordination skill score
#* @param troubleshooting skill score
#* @param equipment_maintenance skill score
#* @param repairing skill score
#* @param programming skill score
#* @param mathematics skill score
#* @param science skill score
#* @param financial_management skill score
#* @param material_management skill score
#* @param personnel_management skill score

# Prediction fuction 
#* @get /pred
function(
    social_perceptiveness = skill_means[["social_perceptiveness"]],
    instructing = skill_means[["instructing"]],
    coordination = skill_means[["coordination"]],
    troubleshooting = skill_means[["troubleshooting"]],
    equipment_maintenance = skill_means[["equipment_maintenance"]],
    repairing = skill_means[["repairing"]],
    programming = skill_means[["programming"]],
    mathematics = skill_means[["mathematics"]],
    science = skill_means[["science"]],
    financial_management = skill_means[["financial_management"]],
    material_management = skill_means[["material_management"]],
    personnel_management = skill_means[["personnel_management"]]
) {
new_data <- data.frame(
  social_perceptiveness = as.numeric(social_perceptiveness),
  instructing = as.numeric(instructing),
  coordination = as.numeric(coordination),
  troubleshooting = as.numeric(troubleshooting),
  equipment_maintenance = as.numeric(equipment_maintenance),
  repairing = as.numeric(repairing),
  programming = as.numeric(programming),
  mathematics = as.numeric(mathematics),
  science = as.numeric(science),
  financial_management = as.numeric(financial_management),
  material_management = as.numeric(material_management),
  personnel_management = as.numeric(personnel_management)
)

predict(model, new_data = new_data)
}

# Example 1: use the mean values for all 12 skills
# http://localhost:8000/pred

# Example 2: input scores of two skills; use means for other skills
# http://localhost:8000/pred?programming=2&mathematics=4

# Example 3: input scores of three skills; use means for other skills
# http://localhost:8000/pred?social_perceptiveness=2&instructing=3&coordination=4