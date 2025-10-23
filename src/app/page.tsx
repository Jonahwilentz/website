import { Container } from "@/components/Container";
import { Heading } from "@/components/Heading";
import { Highlight } from "@/components/Highlight";
import { Paragraph } from "@/components/Paragraph";
import { Products } from "@/components/Products";
import Image from "next/image";

export default function Home() {
  return (
    <Container>
      <span className="text-4xl">👋</span>
      <Heading className="font-black">Hello there! I&apos;m Jonah Wilentz</Heading>
      <Paragraph className="max-w-xl mt-4">
        I&apos;m a Master of Public Policy Candidate and graduate RA interested in{" "}
        <Highlight>data analytics work</Highlight> post-graduate.
      </Paragraph>
      <Paragraph className="max-w-xl mt-4">
        I have{" "}
        <Highlight>2+ years of experience</Highlight> in quantitative data cleaning, merging, analysis, and graphical work, utilizing a range of governmental and private datasets. Over 1 billion data points have been amassed, analyzed, and cleaned over my tenure.
      </Paragraph>
      <Heading
        as="h2"
        className="font-black text-lg md:text-lg lg:text-lg mt-20 mb-4"
      >
        My projects
      </Heading>
      <Products />
    </Container>
  );
}