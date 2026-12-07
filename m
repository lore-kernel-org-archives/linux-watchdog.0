Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617226;
	b=dN0iuzgSdULIsCQe4iUccWK/H62PLiqMHBWd9pC+cJJPdichW4OpXXXERgH3EkXlzFto
	 JdSYtIKbKeJqKCFBxiS8FhoWw27xIncc9XygxM1rwxQYRysFeilLpG1PPeQl+V49xP/2T
	 FHrI97R3/fcalbgk14bTYpQ1NliqqCgJbmbQlqLiGG7oP0yoMAHK8h3sWr2Xu/XLSBEpf
	 CG5VCIp+oECHEj7EltMA8ZKhZwJVhiDxsjSAj0IUX2095F3Y2gX7H3FJZjZBByxoqonb4
	 w18HeFaN4GE/vviawUa7r1hCky2byuXPKpoohBH9eGdzjo9RxW+wDFtfhlzCWtgIxlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617226;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=TwImBMte2AwEnhcj7cpIIVap60/5f/golgKGIquFtlg=;
	b=kzg8bluKTyZnMCe/jLt1dsyw7AqnObvtRbQADkdNqwV9tsIDpsbWOrB3xeXJ/PthqwzO
	 LIbJpRNpmovdhJI5GAhPPjAZyETsWI95LiuZkfwMdK57MWwXwXWmDm0BXkJIGN5ts6rpf
	 9Obkq3BLZMrI1DcYFhdcK5VwZ6ytrftlG6BT2ntzCEvNkXpTPbgFxNBn7RsuWOW40aowW
	 Pa+cqF6o5sX/hAQxENEzHlXJNZZcNxtVvTO/CLYPb6le9BUaaIkM/x7Z16q4+M8M+BjoB
	 pWWs8Y5ZPkZXBF/jNWfEKq2q++0++QqYcdZBuIoh6HynO5rUW/+umx2Zzz6h6g4phrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/qfya4e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F57C606A31F;
	Mon,  7 Dec 2026 04:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/qfya4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2492C1F00A07;
	Mon,  7 Dec 2026 04:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617226;
	bh=TwImBMte2AwEnhcj7cpIIVap60/5f/golgKGIquFtlg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=D/qfya4e2UhyumlTnJi/VeCx44L8jQ8KHFFSpYixdyBAVORJWDv0dCSWe1DU1OyaM
	 YuQ6KEZdC4w2LwcVCtUAD+UoASOqccc2SosUxA6G7LRATNwH/9pcJZO5NPmbm2pUoc
	 VOjoHWTWICmYhV53HNVtD1tKEQdavzjRMUOfJ/pJ1IqG/Lm85MpvXOzYLT1n96Wm04
	 DUj1JjGI8YRIEeciJZkGEyi88Eg9w36EWEtl438hZSgUXljNFMpEeejQ5b+CMGeAVd
	 BGkF72AgMmFWbwM/PFAmj49okprVM5DJwrDG9AHrITn137msbL9CJmHKS1wGEJst0V
	 HCxJB3VNFfb7A==
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] dt-bindings: watchdog: samsung-wdt: Add Exynos7885
 compatible
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 David Virag <virag.david003@gmail.com>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
In-Reply-To: <20261204174814.453359-2-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
 <20261204174814.453359-2-pmenzel@molgen.mpg.de>
Date: Mon, 07 Dec 2026 05:20:22 +0100
Message-Id: <179661722233.531324.3663015382574465610.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 18:48 +0100, Paul Menzel wrote:
> Document the watchdog of the Exynos7885 SoC. It has a bus clock and a
> separate source clock (OSCCLK) for the counter, and there is a single
> instance, whose reset is masked through the PMU. So, like the
> Exynos5515, it needs samsung,syscon-phandle but no samsung,cluster-index.
> 
> It is not compatible with samsung,exynos7-wdt: the PMU bits differ (24
> instead of 23), and it has the second clock.
> 
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
> 
> Notes:
>     Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.
> 
>  Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>

Comments from Sashiko.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
