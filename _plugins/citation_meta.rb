# Assign each citation to a research area and attach its paper preview image.
#
# - Research areas are defined in _data/research_areas.yaml.
# - Paper preview images (and optional area overrides) are defined in
#   _data/citation_images.yaml, matched by DOI/id (case-insensitive).
# - Citations without an image keep their text-only layout.

module ThunameCitations
  # Areas are evaluated in priority order; the first match wins.
  AREA_RULES = [
    ["network-security", [
      "attack", "security", "spoof", "validation", "covert", "tunnel",
      "backdoor", "fingerprint", "phishing", "malware", "vulnerab",
      "privacy", "accountability", "side channel", "denial of service",
      "pulsing", "risp"
    ]],
    ["programmable-networks", [
      "programmable", "p4", "switch", "in-network", "load balancing",
      "caching", "packet filter"
    ]],
    ["cloud-systems", [
      "cloud", "gateway", "video", "camera", "streaming", "data center",
      "collective communication", "distributed deep learning"
    ]],
    ["ipv6-measurement", [
      "ipv6", "address", "prefix", "scan", "topology", "subnet", "hitlist",
      "internet-wide", "port", "probing", "prober", "target generation",
      "router"
    ]],
    ["ai-networks", [
      "learning", "neural", "language", "llm", "agent", "autoregressive",
      "microservice", "diagnosis", "federated"
    ]]
  ].freeze

  def self.area_for(citation)
    title = citation["title"].to_s.downcase
    tags = Array(citation["tags"]).join(",").downcase
    AREA_RULES.each do |area, keywords|
      return area if keywords.any? { |keyword| title.include?(keyword) || tags.include?(keyword) }
    end
    "ipv6-measurement"
  end

  def self.apply(site)
    citations = site.data["citations"]
    return unless citations.is_a?(Array)

    # Merge duplicate entries that differ only in id capitalization
    # (e.g. "doi:10.1109/ICNP..." from sources vs "doi:10.1109/icnp..." from ORCID).
    deduped = {}
    citations.each do |citation|
      key = citation["id"].to_s.downcase
      key = "title:#{citation["title"]}" if key.empty?
      deduped[key] = citation
    end
    citations.replace(deduped.values)

    meta = {}
    Array(site.data["citation_images"]).each do |entry|
      id = entry["id"].to_s.downcase
      meta[id] = entry unless id.empty?
    end

    citations.each do |citation|
      id = citation["id"].to_s.downcase
      overrides = meta[id] || {}

      citation["research_area"] = overrides["area"].to_s if overrides["area"]
      citation["research_area"] ||= area_for(citation)
      citation["image"] ||= overrides["image"].to_s unless overrides["image"].to_s.empty?
    end
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  ThunameCitations.apply(site)
end