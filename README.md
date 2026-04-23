# UNESCAP DTRI Trade Integration Skills

Claude Code-compatible MCP skills covering the Regional Digital Trade Integration Index (RDTII 2.1) data from the United Nations Economic and Social Commission for Asia and the Pacific (ESCAP).

## Overview

The Regional Digital Trade Integration Index (RDTII) measures the readiness of Asia-Pacific economies for digital trade. This project provides structured, MCP-compatible skills that enable Claude Code to access and analyze RDTII 2.1 data across 12 pillars grouped into 4 dimensions.

## Official Resources

- **DTRI Portal**: https://dtri.uneca.org/
- **Trade Integration Data**: https://dtri.uneca.org/escap/trade-integration
- **RDTII 2.1 Methodology Guide**: https://dtri.uneca.org/assets/data/publications/ESCAP-2025-MN-RDTII-2.1-guide-en.pdf
- **ESCAP Dashboard**: https://www.unescap.org/projects/rcdtra

## Skills Structure

### Six Skills Covering All 12 Pillars

| Skill | Pillars Covered | Description |
|-------|----------------|-------------|
| `dtri-overview` | Overview | High-level RDTII framework, methodology, and economy data access |
| `dtri-trade-policy` | 1, 2, 4 | Digital trade policies, agreements, and cybersecurity |
| `dtri-infrastructure` | 3 | Digital connectivity, broadband, and infrastructure |
| `dtri-digital-trust` | 5, 6, 7 | Data governance, digital identity, and consumer protection |
| `dtri-business-framework` | 8, 9, 10 | E-commerce regulations, competition, and digital payments |
| `dtri-innovation-capacity` | 11, 12 | Digital skills and innovation ecosystem |

### RDTII 2.1 Framework

```
RDTII 2.1 Dimensions & Pillars
│
├── Digital Trade Environment (Pillars 1-3)
│   ├── Pillar 1: Digital Trade Policies
│   ├── Pillar 2: Digital Trade Agreements
│   └── Pillar 3: Digital Infrastructure
│
├── Digital Trust & Environment (Pillars 4-7)
│   ├── Pillar 4: Cybersecurity
│   ├── Pillar 5: Data Governance
│   ├── Pillar 6: Digital Identity
│   └── Pillar 7: Consumer Protection
│
├── Business & Regulatory Environment (Pillars 8-10)
│   ├── Pillar 8: E-commerce Regulations
│   ├── Pillar 9: Competition Policy
│   └── Pillar 10: Digital Payments
│
└── Innovation & Capacity (Pillars 11-12)
    ├── Pillar 11: Digital Skills
    └── Pillar 12: Innovation Ecosystem
```

## Installation

1. Clone this repository:
```bash
git clone https://github.com/your-org/unescap-skills.git
cd unescap-skills
```

2. Make the skills manager executable:
```bash
chmod +x skills.sh
```

3. (Optional) Install as a Claude Code skill:
```bash
# Copy to your Claude Code skills directory
cp -r skills/* ~/.claude/skills/
```

## Usage

### List All Skills

```bash
./skills.sh list
```

### Load a Specific Skill

```bash
./skills.sh load dtri-overview
./skills.sh load dtri-trade-policy
```

### Search Across All Skills

```bash
./skills.sh search "data governance"
./skills.sh search "e-commerce"
./skills.sh search "cybersecurity"
```

### Validate MCP Compatibility

```bash
./skills.sh validate
```

### View Pillar Mapping

```bash
./skills.sh pillars
```

### Export a Skill

```bash
# Export to stdout
./skills.sh export dtri-overview

# Export to file
./skills.sh export dtri-trade-policy /tmp/dtri-trade-policy.md
```

## Skill Content

Each skill contains comprehensive information including:

### Frontmatter (MCP-compatible)
- `name`: Skill identifier
- `description`: Comprehensive description
- `version`: Semantic version
- `metadata`: Priority, file patterns, bash patterns
- `topics`: Related topics for discovery

### Content Sections
1. **Overview** - What this pillar/group covers
2. **Key Concepts** - Definitions and terminology
3. **Indicators & Scoring** - How RDTII measures this domain
4. **Country Data Access** - How to find economy-specific data
5. **Methodology Notes** - Scoring approach and limitations
6. **Related Resources** - Links to DTRI/ESCAP publications
7. **Analysis Guidance** - How to interpret and compare scores

## RDTII 2.1 Coverage

### Economies Covered (53)

RDTII 2.1 covers economies across the Asia-Pacific region:

| Subregion | Economies |
|-----------|-----------|
| East & North-East Asia | China, Japan, Republic of Korea, Mongolia, DPR Korea, Taiwan Province of China |
| South-East Asia | ASEAN-10 + Timor-Leste |
| South & South-West Asia | Bangladesh, Bhutan, India, Iran, Maldives, Nepal, Pakistan, Sri Lanka |
| North & Central Asia | Armenia, Azerbaijan, Georgia, Kazakhstan, Kyrgyzstan, Tajikistan, Turkmenistan, Uzbekistan |
| Pacific | Australia, New Zealand, Pacific Island States (14 economies) |
| Developed Economies | United States, Canada, Russian Federation (comparative) |

### Scoring System

| Score Range | Readiness Level |
|-------------|-----------------|
| 81-100 | Very High Readiness |
| 61-80 | High Readiness |
| 41-60 | Medium Readiness |
| 21-40 | Low Readiness |
| 0-20 | Very Low Readiness |

## Development

### Project Structure

```
unescap-skills/
├── skills.sh                 # Main pluggable skills manager
├── skills/
│   ├── dtri-overview/
│   │   └── SKILL.md
│   ├── dtri-trade-policy/
│   │   └── SKILL.md
│   ├── dtri-infrastructure/
│   │   └── SKILL.md
│   ├── dtri-digital-trust/
│   │   └── SKILL.md
│   ├── dtri-business-framework/
│   │   └── SKILL.md
│   └── dtri-innovation-capacity/
│       └── SKILL.md
└── README.md
```

### Adding a New Skill

1. Create a new directory in `skills/`
2. Create `SKILL.md` with proper frontmatter
3. Add the skill name to the `SKILLS` array in `skills.sh`
4. Add description and pillar mapping to the associative arrays in `skills.sh`
5. Run `./skills.sh validate` to check MCP compatibility

## Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

### Content Updates

When updating skill content:
- Cite official DTRI/ESCAP sources
- Include data年份 (year) for time-sensitive information
- Maintain the structured format
- Update the version number in frontmatter

## License

This project is provided for educational and research purposes. The DTRI data and methodology are owned by the United Nations ESCAP.

## Contact

- **RDTII Team**: rdtii@un.org
- **ESCAP Trade, Investment & Innovation Division**: rcdtra@un.org
- **Mailing Address**: United Nations ESCAP, Rajadamnern Nok Avenue, Bangkok 10200, Thailand

## Acknowledgments

- United Nations Economic and Social Commission for Asia and the Pacific (ESCAP)
- Regional Digital Trade Integration (RDTI) Initiative
- Asia-Pacific economies participating in RDTII data collection
