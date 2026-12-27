TODO: socinfo/ for sweet is NOT copied from davinci (wrong hardware IDs).
Extract from a running sweet device (downstream or mainline):
  /sys/firmware/socinfo or /sys/kernel/socinfo (socinfo driver)
Required files: accessory_chip, build_id, chip_family, chip_name, family,
foundry_id, hw_platform, image_crm_version, image_variant, image_version,
images, machine, ncluster_array_offset, ndefective_parts_array_offset,
nmodem_supported, nproduct_id, num_clusters, num_defective_parts,
platform_subtype.
Place under sweet_mainline/socinfo/ before building.
