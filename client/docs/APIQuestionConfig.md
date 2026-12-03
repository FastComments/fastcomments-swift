# APIQuestionConfig

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**tenantId** | **String** |  | 
**name** | **String** |  | 
**question** | **String** |  | 
**helpText** | **String** |  | [optional] 
**createdAt** | **Date** |  | [optional] 
**createdBy** | **String** |  | [optional] 
**usedCount** | **Double** |  | [optional] 
**lastUsed** | **Date** |  | [optional] 
**type** | **String** | One of nps, slider, star, thumbs, choice, multi, emoji, scale. Answers: nps 0-10, slider min-max, star 1-numStars, thumbs 1 (up) or 0 (down), choice &#x3D; option index, multi &#x3D; option indexes (values), emoji/scale &#x3D; option index + 1. | 
**numStars** | **Double** |  | [optional] 
**min** | **Double** |  | [optional] 
**max** | **Double** |  | [optional] 
**defaultValue** | **Double** |  | [optional] 
**labelNegative** | **String** |  | [optional] 
**labelPositive** | **String** |  | [optional] 
**customOptions** | [APIQuestionConfigOption] | Option labels for choice, multi, emoji and scale questions. | [optional] 
**subQuestionIds** | **[String]** |  | [optional] 
**alwaysShowSubQuestions** | **Bool** |  | [optional] 
**subQuestionConditions** | [SubQuestionCondition] | Sub-questions listed here only show when this question&#39;s answer matches. Others always show. | [optional] 
**commentBoxCondition** | [**QuestionCondition**](QuestionCondition.md) | When set, the comment box only shows when this question&#39;s answer matches. | [optional] 
**commentBoxPrompt** | **String** | Placeholder for the comment box when commentBoxCondition reveals it. | [optional] 
**reportingOrder** | **Double** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


