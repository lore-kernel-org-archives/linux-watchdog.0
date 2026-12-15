Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367184;
	b=Z7g1BvhN9m9CUjXmWbwQVNiCt64oRja1Oh4QReH1pevvgX+ag9qBRvzv2blG3vBEL7kB
	 66bWfJ7jq4fLgyIGCM3Gz5gyodPaAchNvUo0Jll+M/hYjTKeUQ9SC5DExHzLC9F+bbDE4
	 vVtbv82TSYcA1UvIiEK8+y0VD+pRiQ4nIHdVe7aZjLuWUYVVqA4OrUx/G9X02teny1n4O
	 mi/N2ul1iwopvEl8NesO+WAhihBHG9k2cTtXBYNMDAF4Z3R8JmGljkv/ffkw8Q5y4p71I
	 2L2w67hixREOpAr7/7MqN+/jHBCi05WlbuCL2ca4TMZL1B1sor6DwoUAz51EKSFJT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367184;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vfI31OhxERbXGSh30ZxK0LOWohKWOGImh4v6U8CAndw=;
	b=LRcHSKxUtzXWbW02ZxUzQfJcgigVrSmKxcXIHJC+zwY53b6biqi3R1G5aQtMHGlS7am1
	 C8Kw/mtg7yy6V7g8sIN/ApDJSSKNtWVnV2+eFK5azrOLmPh/6XQzZA2IOLebS0z2JpE0D
	 lRKDSTBhismq9dTv85PYFuSDF25CKzXgNPN4x9tMCFzvCCZmuZCcBs0PUwVFgX8rvTfWU
	 dti6CdfMWSCXtmhRaJ0c1a3V/QtVxPNa3rPCC5BU2uBLqEMBCMnaKZUK3VNW/c8wuU+zC
	 l5FHxoCHRSzA7+GpPJq2VhwvbpUXXV+1wLYTk+B/MvpEf+79qGGc9Oi11PY6GkEPIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/tR/X/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF571606A32C;
	Tue, 15 Dec 2026 20:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/tR/X/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C511F00936;
	Tue, 15 Dec 2026 20:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367184;
	bh=vfI31OhxERbXGSh30ZxK0LOWohKWOGImh4v6U8CAndw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i/tR/X/4YhbIDtd3yP58Un2Nd2Z42CrB0M0W49IRxZtejbXIQP/XEbzuwJowc9XR3
	 AazUhm4sEeGKUI/4F5bKOu5D5/xZu8I6kXoQfIRXtW0KqkfkyKY1VQ+21vpkQnm4Bl
	 TSBb6Co1udN8O50lBgo2QTEiRgej2MxDYwVnf2bJ/8Yn+zC49YLT7Dt73ZQeuwfWhv
	 dvFp2cR9BYWLBR+IovXLfgKJgwwawa5MyhekFPb0W91Gd4SZtXH3jfrar0w0LBdf9R
	 dp1G+DPFgZw5DYvpKZ4eabsB+IjTBZgqpFCu76ZSPF7mmSgPeRgaJfvkZkEgWZ1D3M
	 0bNjgPucP9oLw==
Date: Tue, 15 Dec 2026 14:39:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Henry Qin <henry.qin@starfivetech.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Ziv Xu <ziv.xu@starfivetech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	devicetree@vger.kernel.org, Xingyu Wu <xingyu.wu@starfivetech.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: watchdog: starfive,jh7100-wdt: Add
 jhb100 support
Message-ID: <179736718235.1310486.10905751853977572052.robh@kernel.org>
References: <20261204135336.632-1-henry.qin@starfivetech.com>
 <20261204135336.632-3-henry.qin@starfivetech.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204135336.632-3-henry.qin@starfivetech.com>


On Fri, 04 Dec 2026 13:53:35 +0000, Henry Qin wrote:
> Add the compatible for the watchdog in the StarFive JHB100 SoC. It has
> an APB and a core clock like the other variants, but only a single core
> reset.
> 
> The register layout differs from JH7110, so it does not use
> starfive,jh7110-wdt as fallback.
> 
> Signed-off-by: Henry Qin <henry.qin@starfivetech.com>
> ---
>  .../watchdog/starfive,jh7100-wdt.yaml         | 25 ++++++++++++++++---
>  1 file changed, 21 insertions(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

