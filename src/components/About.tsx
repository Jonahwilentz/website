"use client";
import { Paragraph } from "@/components/Paragraph";
import Image from "next/image";

import { motion } from "framer-motion";

export default function About() {
  const images = [
    "/images/jonah-profile.png",
    "/images/jonah-profile-1.png",
    "/images/jonah-profile-2.png",
    "/images/jonah-profile-3.png",
  ];
  return (
    <div>
      <div className="grid grid-cols-2 md:grid-cols-4 gap-10 my-10">
        {images.map((image, index) => (
          <motion.div
            key={image}
            initial={{
              opacity: 0,
              y: -50,
              rotate: 0,
            }}
            animate={{
              opacity: 1,
              y: 0,
              rotate: index % 2 === 0 ? 3 : -3,
            }}
            transition={{ duration: 0.2, delay: index * 0.1 }}
            className="relative"
          >
            <Image
              src={image}
              width={200}
              height={400}
              alt="about"
              className="rounded-md object-cover transform rotate-3 shadow-xl block w-full h-40 md:h-60 hover:rotate-0 transition duration-200"
            />
          </motion.div>
        ))}
        {/* 
        // <Image
        //   src="https://images.unsplash.com/photo-1692544350322-ac70cfd63614?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHw1fHx8ZW58MHx8fHx8&auto=format&fit=crop&w=800&q=60"
        //   width={200}
        //   height={400}
        //   alt="about"
        //   className="rounded-md object-cover transform rotate-3 shadow-xl block w-full h-40 md:h-60 hover:rotate-0 transition duration-200"
        // />
        // <Image
        //   src="https://images.unsplash.com/photo-1692374227159-2d3592f274c9?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHw4fHx8ZW58MHx8fHx8&auto=format&fit=crop&w=800&q=60"
        //   width={200}
        //   height={400}
        //   alt="about"
        //   className="rounded-md object-cover transform -rotate-3 shadow-xl block w-full h-40 md:h-60  hover:rotate-0 transition duration-200"
        // />
        // <Image
        //   src="https://images.unsplash.com/photo-1692005561659-cdba32d1e4a1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHwxOHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=60"
        //   width={200}
        //   height={400}
        //   alt="about"
        //   className="rounded-md object-cover transform rotate-3 shadow-xl block w-full h-40 md:h-60  hover:rotate-0 transition duration-200"
        // />
        // <Image
        //   src="https://images.unsplash.com/photo-1692445381633-7999ebc03730?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxlZGl0b3JpYWwtZmVlZHwzM3x8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=800&q=60"
        //   width={200}
        //   height={400}
        //   alt="about"
        //   className="rounded-md object-cover transform -rotate-3 shadow-xl block w-full h-40 md:h-60  hover:rotate-0 transition duration-200"
        // /> */}
      </div>

      <div className="max-w-4xl">
        <Paragraph className=" mt-4">
          Hey there, I&apos;m Jonah Wilentz - a passionate data analyst, policy researcher,
          and quantitative researcher. Welcome to my corner of the
          analytical world!
        </Paragraph>
        <Paragraph className=" mt-4">
          As a Master of Public Policy Candidate and graduate research assistant, I&apos;ve been captivated by the
          art of turning complex datasets into actionable insights. As a data analyst, I
          thrive on transforming raw data into meaningful policy recommendations.
          My goal is to not just analyze data, but to build evidence-based solutions
          that seamlessly merge statistical rigor and policy impact.
        </Paragraph>

        <Paragraph className=" mt-4">
          But my journey doesn&apos;t stop at analysis. With extensive experience in quantitative research
          and a mind brimming with policy insights, I&apos;ve ventured into the realm of
          policy writing. From research papers that unravel complex environmental trends to policy briefs
          that inform decision-makers, I weave data and analysis to inform, educate,
          and inspire change.
        </Paragraph>
        <Paragraph className=" mt-4">
          What sets me apart is my unwavering commitment to data-driven policy. I believe
          that rigorous analysis and practical application go hand in hand. My expertise in statistical methods
          ensures that every project I undertake not only meets academic standards
          but also provides real-world policy value.
        </Paragraph>
        <Paragraph className=" mt-4">
          Through this website, I aim to share my research, insights, and
          analytical work with you. Whether you&apos;re a fellow researcher seeking
          methodological insights, a policymaker in search of evidence-based recommendations, or simply someone
          who appreciates the power of data-driven decision making, there&apos;s something
          here for you.
        </Paragraph>
        <Paragraph className=" mt-4">
          Join me on this journey of data and policy, analysis and impact,
          research and application. Together, we can explore the boundless possibilities
          of evidence-based policymaking and quantitative research, all while reveling in the sheer power
          of thoughtful analysis.
        </Paragraph>
        <Paragraph className=" mt-4">
          Thank you for being here, and I can&apos;t wait to embark on this
          analytical adventure with you.
        </Paragraph>
      </div>
    </div>
  );
}
