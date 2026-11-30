SELECT
    timeseries.externalId,
    array(
        node_reference("icapi_dm_space", assets.externalId)
    ) AS assets,
    timeseries.isStep,
    timeseries.type,
    timeseries.space
FROM
    cdf_data_models(
        "cdf_cdm",
        "CogniteCore",
        "v1",
        "CogniteTimeSeries"
    ) AS timeseries
LEFT JOIN
    cdf_data_models(
        "cdf_cdm",
        "CogniteCore",
        "v1",
        "CogniteAsset"
    ) AS assets
ON
    split_part(timeseries.externalId, ":", 1) = assets.externalId