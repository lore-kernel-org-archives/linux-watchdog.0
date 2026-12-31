Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733596;
	b=FEyv/arVaPrJBITvmtnK7vM2K8KiVfLbYdDxwK6KPFXFeAqePjp2ue7Ta3BGrvOh+094
	 /yyH/y284f6pP0ukcAlaMPr6p76t3bJFPlOf8c/bTW8e+Vh5Ahtb/OWXeStMBEOVtxcgE
	 cIH6wiBCeZaFTBkJA5e615XMX7RkcGytCDuna86DV8MN7am3TBAI55Bzee5ZRjU1jCYl5
	 6NOEfygJWWeOq7oyuY27/oADlHOb1BFRO1OUcmyW53wny7DGCJT6ts/d+Fm/Z7EeH0m0p
	 s+VsKoSkKHHMuMYslJXbVbUh4F+/Z2jaBBmRqn4SW/CWYbVmBRYiw7wSg27/OG5QjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733596;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ElrU0+8X6Wg6gClIpKDsJ77EvugemuBbK4v7Itb4Qt8=;
	b=KrPWynvksUmHl9SEWPgemqkgBzahVvjZXzvy3I3bHRlKPKdLLKTrljnugMuuKw91pwbm
	 LPNmhR5SkQAoUzl5tGzC47aj9pyi01KRxbe0hylW00MRpWJNvwjaqX8KUjZdS8rsVWfoe
	 v/nHmqt2q2y6QYaBeHGh1TjCGhrYrkHgaJx2s29PG+c5KoWIbYF3WFeKKSFCsj224M4u6
	 HOq+nAgSvVbOU5fR5AbNtUP+pOFBmf8TdPrAg1BfBQW07EHHsfcpCcHYI+PJXkyrulmMh
	 H+IGnjimYj5qFcaqJZJ0FqtXqS+1oHgoz6JbWhb67IDYfD4d+RqwLoGAnJsXzQqBy1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/ie5bcp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4438606A31F;
	Thu, 31 Dec 2026 16:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/ie5bcp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2DF11F000C4;
	Thu, 31 Dec 2026 16:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798733595;
	bh=ElrU0+8X6Wg6gClIpKDsJ77EvugemuBbK4v7Itb4Qt8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U/ie5bcpmWftsxF08eSUaENc6egyTc+67IskFHfyc1SgyNBs9/r5nfWne72lTW34u
	 PdNryDzJNJpJMOFOuPXnKBxHrfEOsch8FLY85TsnRflYbdjMeMDyUa+6qcxIjJEPXa
	 A145iV9D8IlfNHUp8TKuYNaXcbIcYfZwFZCc9AHc/An7AiUWXaP5pqPLb+NTWr2Vv6
	 PkN96DdVe4SFCcWbm2jUuNupr3CpNO+U6AfRhzCNxQIKfIwRVvUDe6PSox5OPdykg7
	 W8fCBYcRT2tH/Fi1c7aNsLZlJyrKLMbQoEDArfNI/FzePo9UMYR75OOo59aFMYy+lC
	 Bd2PgXsudDg3w==
Date: Thu, 31 Dec 2026 10:13:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
Cc: linux@roeck-us.net, wim@linux-watchdog.org, devicetree@vger.kernel.org,
	conor+dt@kernel.org, krzk+dt@kernel.org, linux-rtc@vger.kernel.org,
	priyanka.jain@nxp.com, linux-hwmon@vger.kernel.org,
	lakshay.piplani@nxp.com, linux-kernel@vger.kernel.org,
	alexandre.belloni@bootlin.com, linux-watchdog@vger.kernel.org,
	vikash.bansal@nxp.com
Subject: Re: [PATCH v10 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Message-ID: <179873359067.450686.1992407985808532226.robh@kernel.org>
References: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
 <20261231082247.1969688-2-shivprakash.gupta@nxp.com>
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
In-Reply-To: <20261231082247.1969688-2-shivprakash.gupta@nxp.com>


On Thu, 31 Dec 2026 13:52:44 +0530, Shiv Prakash Gupta wrote:
> Add a Devicetree binding for the NXP PCF8525 I2C RTC. Describe the
> optional INTA interrupt used for RTC alarm and timestamp events, and
> the INTB interrupt used by the watchdog.
> 
> Add properties to select the temperature-compensation crystal model
> and the initial watchdog timeout.
> 
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Signed-off-by: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>
> ---
>  .../devicetree/bindings/rtc/nxp,pcf8525.yaml  | 96 +++++++++++++++++++
>  MAINTAINERS                                   |  7 ++
>  2 files changed, 103 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf8525.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

