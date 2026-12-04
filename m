Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346600;
	b=W/I2PNwb2hSEj/c/k6rNlelbTdLH/q0R628DyU6Vc5AmRiL8kU+h/rge0Va2tcAIAz2H
	 ACzeNJwz8BqRoROryxYBGzarxKCtRUr/57Kz7210GopmYNnTLiBopTe8v3H3gchEmctL2
	 D9dB8IPWfibbxSZFxuLxx2Z4EjxUOoxn98Azq5KmUFXK3l8sK8K0kzF1BYfy25+aTdPVB
	 W5yUja/897MM0ryUazFBddBsmldxunXtcrYHIIvKd8xZwwhtC/RW4UthzZhIF+svb49mG
	 DqpfWUSumGQ/nPlbHmPV5HWaor6RzjZ4ukgrIJaPeS0mQCBDEXHG8VVryMPP99nz9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346600;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=XJ3/eCYoFPk/FOTvu1EzBNKi6B5pqMWK0+ekxbmD9rM=;
	b=ZK3kjfeP4b/RCSsZIaAbjqW/fEAX5avsKKUlp0ePelaPKAvFUltw/TrRSDFz3zr9zOr3
	 A39LewJzTuyoZFQqzEYVPA2p2eHXCr1/h3BQ/i5jvPese57v6kbPe3FGv6LhdY4Qqbd1j
	 mWzmKuOoF11loe9bPxCD+nVdypbYhK6LbWB5k8D+VJDEXGv3Ox8RV0ZWQJHHxQwyFGzWD
	 fZH5EYHxgS92LEFf+iNedpPEk9lrz7HOwZCzQiOKBJNMMQMbwMcVofHuB2Qrb/b1KGgRu
	 AgQgcglW2+J00eTQ69OWaees6Gify7WYySS2JdJ0iGlMwfEG5Sd9BZCd4Y6sa2fb2gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=dW2Imult;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0885B606A322
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 01:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0885B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=dW2Imult
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id ZFyExAg4syb4YZHoFxNAYY; Fri, 04 Dec 2026 01:09:59 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZHoFxLGb6I1BWZHoFxghXp; Fri, 04 Dec 2026 01:09:59 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1212e7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EUspDBNiAAAA:8
 a=Hf9pHQ_i5Mi2aaTDd6cA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=XJ3/eCYoFPk/FOTvu1EzBNKi6B5pqMWK0+ekxbmD9rM=; b=dW2ImultvCu/IkQ/haMHACXF8j
	lfWkPJ0m+76IYzxsKrXrWxcY4MLD5E9dewajNpMIR2Nznv2WPb69OjxaX6QV3PTGpq3o7bBHNlXkC
	vFTeF68XqXUCBECfAaBEHVXxR7b4cFyNxhQbOW2WthM2ZkB1gESsAr5ePDYxNrCPjXWiHc5u3Cx+J
	bPX/NlRWPBLTXE3lF2f+kG77i/hyX627icZekLISsqros7OXb8andXWaO6Wai//U3RIn/2mVFrC3b
	6+WpUjPguEyqt48ukkZXuxpIAdlyMTrcHc1NSm80JcVFJD3RUs6eEgqyHqjgwetir14J/xkluTRc3
	23X8ytzw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54252 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZHoE-00000003FTT-3SrZ;
	Fri, 04 Dec 2026 06:39:58 +0530
Date: Thu, 3 Dec 2026 17:09:58 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH] watchdog: qcom: Trigger the watchdog bite on panic for
 IPQ SoCs
Message-ID: <ab095f64-de85-4cad-9faa-a90156100c73@roeck-us.net>
References: <20261202-ipq_wdt_reset-v1-1-30097dfb735c@oss.qualcomm.com>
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
In-Reply-To: <20261202-ipq_wdt_reset-v1-1-30097dfb735c@oss.qualcomm.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZHoE-00000003FTT-3SrZ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54252
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 64
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOhZAQZyZuQ6aTArck9k/36/8F+x0JhN2zetH3oc9zukEoGSC/+Nv0/bmXieShkadRShwuxAHWuVUF43Yh6yjUegaRVemYw+zaX5tFyMl1gyn5OO4QtJ
 iexBbGBe6S7edgSiiH25ZmADuEQTIXHgiIgQbFO0d8DKpPSKVbNXUsUhrsBv5j7TCuDPRVZ6f7yMXY0cvIB8S3z1t35T1ivOsBqy6VnRf06Egoifom+y0G8p

On Wed, Dec 02, 2026 at 04:08:08PM +0530, Kathiravan Thirumoorthy wrote:
> On IPQ5424, IPQ5210 and IPQ9650, the secure firmware collects the CPU
> context only in the non-secure watchdog bite flow. Today the watchdog
> restart handler is registered with priority 0, the lowest, so it runs
> only after the PSCI restart handler (129). So on panic, the system always
> resets through PSCI SYSTEM_RESET and the CPU context is lost.
> 
> For these SoCs, register the restart handler with the highest priority
> (255), so that it gets executed before the PSCI restart handler, and
> trigger the watchdog bite only when a panic is in progress. Regular
> reboots return early from the handler and continue to the PSCI restart
> handler, as before. The watchdog is no longer used as a fallback if the
> PSCI reset fails, which is not expected on these SoCs.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

Applied.

Thanks,
Guenter
