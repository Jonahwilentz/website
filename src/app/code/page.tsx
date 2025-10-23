import { Container } from "@/components/Container";
import { Heading } from "@/components/Heading";
import { Paragraph } from "@/components/Paragraph";
import { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Overarching Code | Jonah Wilentz",
  description:
    "Comprehensive collection of code projects and analyses from summer research work, showcasing diverse programming skills and analytical capabilities.",
};

export default function CodePage() {
  return (
    <Container>
      <div className="max-w-4xl mx-auto">
        <div className="mb-8">
          <Link 
            href="/projects" 
            className="text-blue-600 hover:text-blue-800 underline mb-4 inline-block"
          >
            ← Back to Projects
          </Link>
        </div>

        <Heading className="font-black mb-6">
          Overarching Code
        </Heading>

        <div className="prose prose-lg max-w-none mb-8">
          <Paragraph>
            This project represents a comprehensive collection of code and analytical work 
            completed during summer research activities. The repository contains diverse 
            programming projects demonstrating proficiency across multiple statistical 
            and analytical tools.
          </Paragraph>

          <Paragraph>
            The codebase includes various data analysis projects, statistical modeling work, 
            and data visualization implementations. Each component showcases different aspects 
            of quantitative research methodology and programming best practices.
          </Paragraph>

          <Paragraph>
            Key areas covered include data cleaning and preprocessing, exploratory data analysis, 
            statistical modeling, and results visualization. The work demonstrates versatility 
            in programming languages and analytical approaches used in research contexts.
          </Paragraph>
        </div>

        <div className="bg-gray-50 p-6 rounded-lg mb-8">
          <h3 className="text-xl font-semibold mb-4">Project Details</h3>
          <div className="grid md:grid-cols-2 gap-4">
            <div>
              <h4 className="font-medium text-gray-900">Technologies Used</h4>
              <p className="text-gray-600">Stata, Python, R, Statistical Analysis</p>
            </div>
            <div>
              <h4 className="font-medium text-gray-900">Project Type</h4>
              <p className="text-gray-600">Research Code Collection</p>
            </div>
            <div>
              <h4 className="font-medium text-gray-900">Focus Area</h4>
              <p className="text-gray-600">Environmental Policy, Data Analysis</p>
            </div>
            <div>
              <h4 className="font-medium text-gray-900">Time Period</h4>
              <p className="text-gray-600">Summer Research 2024</p>
            </div>
          </div>
        </div>

        <div className="border-2 border-dashed border-gray-300 p-8 rounded-lg text-center">
          <h3 className="text-xl font-semibold mb-4">Download Complete Code Collection</h3>
          <p className="text-gray-600 mb-6">
            Access the full repository of summer research code including Stata scripts, 
            data analysis files, and statistical modeling work.
          </p>
          
          <a
            href="/code/overall-summer-code.zip"
            download="overall-summer-code.zip"
            className="inline-flex items-center px-6 py-3 border border-transparent text-base font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 transition-colors"
          >
            <svg className="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            Download Code Collection (.zip)
          </a>
          
          <p className="text-sm text-gray-500 mt-4">
            File size: ~1.2MB | Format: ZIP archive
          </p>
        </div>

        <div className="mt-8 p-6 bg-blue-50 rounded-lg">
          <h3 className="text-lg font-semibold mb-3">Code Structure</h3>
          <div className="text-sm text-gray-700 space-y-2">
            <p><strong>Clean Air Act Analysis:</strong> EPA enforcement data analysis and replication scripts</p>
            <p><strong>Data Cleaning Scripts:</strong> Automated data preprocessing and validation</p>
            <p><strong>Statistical Analysis:</strong> Time series analysis and trend identification</p>
            <p><strong>Visualization Code:</strong> Publication-ready graphs and charts</p>
            <p><strong>Research Documentation:</strong> Comprehensive analysis of environmental policy trends</p>
          </div>
        </div>

        <div className="mt-8 p-6 bg-green-50 rounded-lg">
          <h3 className="text-lg font-semibold mb-3">Technical Skills Demonstrated</h3>
          <div className="flex flex-wrap gap-2">
            <span className="px-3 py-1 bg-blue-100 text-blue-800 rounded-full text-sm">Stata</span>
            <span className="px-3 py-1 bg-green-100 text-green-800 rounded-full text-sm">Statistical Analysis</span>
            <span className="px-3 py-1 bg-purple-100 text-purple-800 rounded-full text-sm">Data Visualization</span>
            <span className="px-3 py-1 bg-orange-100 text-orange-800 rounded-full text-sm">Environmental Policy</span>
            <span className="px-3 py-1 bg-red-100 text-red-800 rounded-full text-sm">Time Series Analysis</span>
            <span className="px-3 py-1 bg-yellow-100 text-yellow-800 rounded-full text-sm">Data Cleaning</span>
          </div>
        </div>
      </div>
    </Container>
  );
}
