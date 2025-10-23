import epaAnalysis from "public/images/epa-analysis.png";
import epaAnalysis2 from "public/images/epa-analysis-2.png";
import epaAnalysis3 from "public/images/epa-analysis-3.png";
import epaAnalysis4 from "public/images/epa-analysis-4.png";
import coAuthoredPaper from "public/images/co-authored-paper.png";
import coAuthoredPaper1 from "public/images/co-authored-paper-1.png";
import coAuthoredPaper2 from "public/images/co-authored-paper-2.png";
import coAuthoredPaper3 from "public/images/co-authored-paper-3.png";
import overarchingCode from "public/images/overarching-code.png";
import overarchingCode1 from "public/images/overarching-code-1.png";
import overarchingCode2 from "public/images/overarching-code-2.png";
import overarchingCode3 from "public/images/overarching-code-3.png";
import portfolioWebsite from "public/images/portfolio-website.png";
import portfolioWebsite2 from "public/images/portfolio-website-2.png";

export const products = [
  {
    href: "/images/Time_Series_Graphs.pdf",
    title: "EPA Enforcement Analysis",
    description:
      "Comprehensive statistical analysis of EPA enforcement actions and Clean Air Act compliance trends using Stata.",
    thumbnail: epaAnalysis,
    images: [epaAnalysis, epaAnalysis2, epaAnalysis3, epaAnalysis4],
    stack: ["Stata", "Statistical Analysis", "Data Visualization", "Environmental Policy"],
    slug: "epa-enforcement-analysis",
    content: (
      <div>
        <p>
          This project involved a comprehensive replication and analysis of EPA enforcement data 
          spanning from 1973 to 2018. The analysis focused on understanding trends in environmental 
          enforcement actions, penalty assessments, and compliance outcomes under the Clean Air Act.
        </p>
        <p>
          Key findings included the identification of significant trends in penalty relief cases, 
          enforcement case initiations and conclusions, and monetary assessments over time. The 
          analysis utilized advanced statistical techniques in Stata to create publication-ready 
          visualizations and identify critical inflection points in EPA enforcement patterns.
        </p>
        <p>
          The project demonstrates expertise in statistical programming, environmental policy analysis, 
          and data visualization techniques. All code was written with proper documentation and 
          follows best practices for reproducible research.
        </p>
      </div>
    ),
  },
  {
    href: "/images/Wilentz_Sims_Shimshack_GM Emissions_Report 30May2025 copy.pdf",
    title: "Co-authored White Paper",
    description:
      "Comprehensive policy analysis and research paper on environmental enforcement trends, demonstrating expertise in policy writing and data-driven analysis.",
    thumbnail: coAuthoredPaper,
    images: [coAuthoredPaper, coAuthoredPaper1, coAuthoredPaper2, coAuthoredPaper3],
    stack: ["Policy Analysis", "Research Writing", "Data Analysis", "Environmental Policy"],
    slug: "co-authored-white-paper",
    content: (
      <div>
        <p>
          This co-authored white paper represents a comprehensive analysis of environmental enforcement 
          trends and policy implications. The research combines rigorous statistical analysis with 
          clear policy recommendations, demonstrating expertise in both quantitative research methods 
          and policy writing.
        </p>
        <p>
          The paper showcases advanced analytical skills including time series analysis, trend identification, 
          and policy impact assessment. The writing demonstrates the ability to translate complex 
          statistical findings into accessible policy recommendations for stakeholders and decision-makers.
        </p>
        <p>
          Key contributions include the identification of critical inflection points in enforcement 
          patterns, analysis of monetary penalty trends, and development of evidence-based policy 
          recommendations. The research methodology follows academic standards while maintaining 
          practical applicability for policy implementation.
        </p>
        <p>
          This work demonstrates proficiency in research design, statistical analysis, policy writing, 
          and the ability to communicate complex findings to diverse audiences including policymakers, 
          researchers, and the general public.
        </p>
      </div>
    ),
  },
  {
    href: "/code",
    title: "Overarching Code",
    description:
      "Comprehensive collection of code projects and analyses from summer research work, showcasing diverse programming skills and analytical capabilities.",
    thumbnail: overarchingCode,
    images: [overarchingCode, overarchingCode1, overarchingCode2, overarchingCode3],
    stack: ["Python", "R", "Stata", "Data Analysis", "Statistical Programming"],
    slug: "overarching-code",
    content: (
      <div>
        <p>
          This project represents a comprehensive collection of code and analytical work 
          completed during summer research activities. The repository contains diverse 
          programming projects demonstrating proficiency across multiple statistical 
          and analytical tools.
        </p>
        <p>
          The codebase includes various data analysis projects, statistical modeling work, 
          and data visualization implementations. Each component showcases different aspects 
          of quantitative research methodology and programming best practices.
        </p>
        <p>
          Key areas covered include data cleaning and preprocessing, exploratory data analysis, 
          statistical modeling, and results visualization. The work demonstrates versatility 
          in programming languages and analytical approaches used in research contexts.
        </p>
        <p>
          This collection represents the breadth of technical skills developed through 
          hands-on research experience, from initial data collection through final 
          analysis and presentation of results.
        </p>
      </div>
    ),
  },
];
