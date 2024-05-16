import { InputHTMLAttributes, forwardRef } from "react";
import { cn } from "@/lib/utils";

export const Input = forwardRef<HTMLInputElement, InputHTMLAttributes<HTMLInputElement>>(
  ({ className, ...props }, ref) => (
    <input
      ref={ref}
      className={cn(
        "h-10 w-full rounded-lg border border-marlow-ink/15 bg-white px-3 text-sm focus:border-marlow-wine focus:outline-none",
        className
      )}
      {...props}
    />
  )
);
Input.displayName = "Input";
