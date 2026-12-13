--- Query 1: Create AI Platforms Table ---

CREATE TABLE ai_platforms (platform_id VARCHAR(50) PRIMARY KEY, company VARCHAR(80), platform_name VARCHAR(50), website VARCHAR(70), country_region VARCHAR(80),
platform_type VARCHAR(50), web_available VARCHAR(50), mobile_available VARCHAR(50), desktop_available VARCHAR(50), free_plan VARCHAR(50), paid_plan VARCHAR(50),
enterprise_plan VARCHAR(50), api_available VARCHAR(50), multilingual VARCHAR(50), multimodal VARCHAR(50), source_id VARCHAR(50), data_as_of DATE);

--- Query 2: Create AI Models Table ---

CREATE TABLE ai_models (model_id VARCHAR(50) PRIMARY KEY, platform_id VARCHAR(50), model_name VARCHAR(100), model_family VARCHAR(80), model_version VARCHAR(80),
model_status VARCHAR(80), release_date DATE, retirement_date DATE, context_window BIGINT, max_output_tokens BIGINT, knowledge_cutoff DATE, reasoning VARCHAR(50),
text_input VARCHAR(50), image_input VARCHAR(50), audio_input VARCHAR(50), video_input VARCHAR(50), text_output VARCHAR(50), web_search VARCHAR(50), file_analysis VARCHAR(50),
computer_use VARCHAR(50), coding VARCHAR(50), multilingual VARCHAR(50), api_available VARCHAR(50), source_id VARCHAR(50), data_as_of DATE);

--- Query 3: Create AI Features Table ---

CREATE TABLE ai_features (feature_id VARCHAR(50) PRIMARY KEY, platform_id VARCHAR(50), model_id VARCHAR(50), category VARCHAR(80), feature_name VARCHAR(80),
feature_type VARCHAR(80), available VARCHAR(80), availability_date DATE, retirement_date DATE, current_or_historical VARCHAR(80), capability_description TEXT,
evidence TEXT, source_id VARCHAR(50), data_as_of DATE, notes TEXT);

--- Query 4: Create API Analysis Table ---

CREATE TABLE api_analysis (api_id VARCHAR(50) PRIMARY KEY, platform_id VARCHAR(50), model_id VARCHAR(50), api_name VARCHAR(80), api_available VARCHAR(80),
input_price VARCHAR(80), output_price VARCHAR(80), context_window BIGINT, rate_limit VARCHAR(80), streaming VARCHAR(80), python_sdk VARCHAR(80), javascript_sdk VARCHAR(80),
rest_api VARCHAR(80), structured_output VARCHAR(80), tool_calling VARCHAR(80), batch_api VARCHAR(80), caching VARCHAR(80), performance_metric VARCHAR(80), source_id VARCHAR(50),
data_as_of DATE);

--- Query 5: Create Use Cases Table ---

CREATE TABLE use_cases (usecase_id VARCHAR(50) PRIMARY KEY, platform_id VARCHAR(50), model_id VARCHAR(50), feature_id VARCHAR(50), category VARCHAR(80), use_case VARCHAR(80), task TEXT, target_user VARCHAR(80), industry VARCHAR(80),
capability_required TEXT, evidence TEXT, usage_data_available VARCHAR(80), usage_metric VARCHAR(80), source_id VARCHAR(50), data_as_of DATE, notes TEXT);

--- Query 6: Create Benchmark Performance Table ---

CREATE TABLE benchmark_performance (benchmark_id VARCHAR(50) PRIMARY KEY, platform_id VARCHAR(50), model_id VARCHAR(50), feature_id VARCHAR(50), category VARCHAR(80),
benchmark_name VARCHAR(80), benchmark_task TEXT, score DECIMAL(10,2), score_unit VARCHAR(80), rank_reported VARCHAR(80), test_date DATE, source_type VARCHAR(80),
source_id VARCHAR(80), data_as_of DATE);

--- Query 7: Create Pricing Table ---

CREATE TABLE pricing (pricing_id VARCHAR(50) PRIMARY KEY, platform_id VARCHAR(50), model_id VARCHAR(50), plan VARCHAR(80), pricing_type VARCHAR(80), input_price DECIMAL(10,4),
output_price DECIMAL(10,4), currency VARCHAR(80), billing_unit VARCHAR(80), effective_date DATE, end_date DATE, price_change_type VARCHAR(80), source_id VARCHAR(80), data_as_of DATE);

--- Query 8: Create Sources Table ---

CREATE TABLE sources (source_id VARCHAR(50) PRIMARY KEY, company VARCHAR(80), source_title VARCHAR(80), source_type VARCHAR(80), url TEXT, publication_date DATE,
retrieved_date DATE, information_supported TEXT, reliability_note TEXT, notes TEXT);

--- Query 9: Platform Feature Availability ---

SELECT ai_platforms.platform_name, COUNT(ai_features.feature_id) FROM ai_platforms LEFT JOIN ai_features ON ai_platforms.platform_id = ai_features.platform_id
AND ai_features.available = 'Yes' AND ai_features.current_or_historical = 'Current' GROUP BY ai_platforms.platform_id, ai_platforms.platform_name ORDER BY COUNT(ai_features.feature_id) DESC;

--- Query 10: Model Capability Comparison ---

SELECT ai_platforms.platform_name, ai_models.model_name, ai_models.model_status, ai_models.context_window, ai_models.max_output_tokens,
ai_models.reasoning, ai_models.text_input, ai_models.image_input,  ai_models.audio_input, ai_models.video_input, ai_models.text_output,
ai_models.web_search, ai_models.file_analysis, ai_models.computer_use, ai_models.coding, ai_models.multilingual, ai_models.api_available
FROM ai_models JOIN ai_platforms ON ai_models.platform_id = ai_platforms.platform_id ORDER BY ai_platforms.platform_name, ai_models.model_name;

--- Query 11: API Functionality Assessment ---

SELECT ai_platforms.platform_name, ai_models.model_name, api_analysis.context_window, api_analysis.structured_output, api_analysis.tool_calling,
api_analysis.batch_api, api_analysis.performance_metric FROM ai_models JOIN ai_platforms ON ai_models.platform_id = ai_platforms.platform_id
JOIN api_analysis ON ai_models.model_id = api_analysis.model_id ORDER BY ai_platforms.platform_name, ai_models.model_name;

--- Query 12: Benchmark Performance Comparison ---

SELECT ai_platforms.platform_name, ai_models.model_name, benchmark_performance.benchmark_name, benchmark_performance.category, benchmark_performance.score
FROM benchmark_performance JOIN ai_models ON benchmark_performance.model_id = ai_models.model_id
JOIN ai_platforms ON ai_models.platform_id = ai_platforms.platform_id ORDER BY benchmark_performance.category, benchmark_performance.benchmark_name, benchmark_performance.score DESC;

--- Query 13: API Pricing Comparison ---

SELECT ai_platforms.platform_name, ai_models.model_name, pricing.input_price, pricing.output_price, pricing.currency, pricing.billing_unit
FROM pricing JOIN ai_models ON pricing.model_id = ai_models.model_id JOIN ai_platforms ON ai_models.platform_id = ai_platforms.platform_id
ORDER BY pricing.input_price ASC, pricing.output_price ASC;

--- Query 14: Feature Gaps ---

SELECT ai_platforms.platform_name, ai_features.feature_name, ai_features.category, ai_features.available, ai_features.current_or_historical
FROM ai_features JOIN ai_platforms ON ai_features.platform_id = ai_platforms.platform_id WHERE ai_features.available = 'Yes' OR ai_features.available IS NULL
ORDER BY ai_platforms.platform_name, ai_features.category, ai_features.feature_name;

--- Query 15: Model Capability Gaps ---

SELECT ai_platforms.platform_name, ai_models.model_name, ai_models.reasoning, ai_models.text_input, ai_models.image_input, ai_models.audio_input,
ai_models.video_input, ai_models.text_output, ai_models.web_search, ai_models.file_analysis, ai_models.computer_use, ai_models.coding, ai_models.multilingual,
ai_models.api_available FROM ai_models JOIN ai_platforms ON ai_models.platform_id = ai_platforms.platform_id WHERE ai_models.reasoning = 'No'
OR ai_models.text_input = 'No' OR ai_models.image_input = 'No' OR ai_models.audio_input = 'No' OR ai_models.video_input = 'No' OR ai_models.text_output = 'No'
OR ai_models.web_search = 'No' OR ai_models.file_analysis = 'No' OR ai_models.computer_use = 'No' OR ai_models.coding = 'No' OR ai_models.multilingual = 'No'
OR ai_models.api_available = 'No' ORDER BY ai_platforms.platform_name, ai_models.model_name;




