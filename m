Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710287;
	b=5UWhLH4ZaWmjU0WWfskez++P8E1pCywBFKDywrCIfBuBR5lirZnyl59zUmmCJ8YhxBjj
	 36XBJu7+x8PqaPmha3ZCSqWA2iDQrRV2jbuhqf98P9gyZW+dcKRf3MzX7Y+u18C4002+U
	 c7KEbTYEqaFrnzV9dkYZPmSNFZ7UGuHoxyVk0EyxBpzScm5F8yoKs0X40Dje9BNwPjH6Y
	 owiWnYu/6xhHZoDoHGEe4oYstdkT4TTORmlnXtHjOrPGWqhWeeRT37APVzQpzkQNUqUf+
	 NRHMwjjZQ16uIEx+C0LpyrTTrr6B4odEqJmckZCQxiAcr7QDH/LxVGY5yH2UYRsXR9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e5qw9ive0c43y54rNfLNR4BC+BW0ARzN2Y8LXOr4Vvc=;
	b=gs/G4BcWkrbn0OYTvWflxnUt6/5LR7qNN/HQNtTuSG77BCjOqDu7nON1Mua3XxZY45S0
	 9VqHR9TOaEtFMnO/YVBYe7yQ3/4haEY6GbL1vNOLYUR3IqiS/J5xU50PFqQpyIRhzyN8V
	 PK3R5APzZjH8x4DGbw+uSI0173UOCk0whB6ctnefqyTae91bkgVOPEtaex7haQYEAq0cm
	 vqQKMpv6PTbAiW5uoTZgARh++6kvR3RND9Jtk9Cir2IGfpaIaGB8N0il6RnQJTC2tMKWh
	 nSLA6V7JRdRxoCAJI6kvvxf02yPu7O6Vcy0IGD2uJUmRaWMMGMaOd9adAWEA47P/8Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcy3Z85C;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F267606A31D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 06:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F267606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcy3Z85C
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so900287a91.0
        for <linux-watchdog@vger.kernel.org>; Mon, 07 Dec 2026 22:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710287; x=1797315087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5qw9ive0c43y54rNfLNR4BC+BW0ARzN2Y8LXOr4Vvc=;
        b=fcy3Z85C91+UgTLGDo4OJMCOzLMtdbQ3dxZRF2XkJnN02Gi5lqCnStf7UeSBImnICG
         +bwep1ATpZ0rztOyDVdpWwEIaGK3RZzlLBBFqDKMcn9U5LFPXlbMoUGBvn7CgxFEq1ra
         BlcD5xStlYd2OO0UGVSgQAGE5SzEXJNWoTGqdNNg7YHOXSnBES3aK6/2PTRGPELxHt8T
         T5xQGqiBdsOpdSd0zSojQqt6leCEcE5lzU/AfWLwFe+/LDaAVUKjTeuw6PMjbTxmdxHS
         2H0aHdHLjITMnnhPEfg3mo2BjctJ0R7Qyaxfd902nj25l+r6HLLnhgyg6barAzCmgcEF
         bKLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710287; x=1797315087;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5qw9ive0c43y54rNfLNR4BC+BW0ARzN2Y8LXOr4Vvc=;
        b=hkd4nGlRF0H2mG7XoEnyljhQF43FBCo3apcvg5KErOjaN+KpkPdwD+G2gxIJu67qed
         ivIXDYVRskXnGePoMbTx0ZydiQcglOzDlLxouwGgZuil+cnfoU38cMraj89TjWiveiWv
         1c2NW9qSGVJSzCW3xx3IjOYnq7raa/7Px5NpbuESGTuRd/6OYBPPsfJo1UoiRjK9YTkb
         Fek/BSUrQpGW5juNrqJIQuOwKVrbFIY1zPTqEcPfCSxpRceRZiJkFqJ0QSlRokFgET0j
         woMOG1A1OKGMR4n7lfv2Ajp3G984qBR0ZmVnNUAj3EWe8FGJKZzzaqEwORhSGZqgGUdS
         Y8Bg==
X-Gm-Message-State: AB4q+uFT2HH+67UuiY6aL3b2WSpWPYAB9o65qHjaXf4i/dSy1+vM+krM
	znq9urqbt2DqtetNJSvHj/BgJT7xUjajkPd3/DS2vPr2FGYkzRR6HVzBo29UyTcT
X-Gm-Gg: AZFdTZc3kVxWvVbJSjBgpVpJ4AvIN7NCEBLSEogvv33BGTJNmze97vX4plxfa43F4Hs
	rPAfm2aWn2+bzYTDK5pkwcbop4UPO6fYeA315VG4ya1VT1lGBkS2zCKSapXqAbJem/zbtMqebFY
	Dj1a62mDSYCTk1GOPbNMUYlFYGA4rkY+GGaIu79RgEQIGIsH4xF/HzR/RRdH0rzPDBUOzwPnzgt
	doGz3/OAoVf/FxlPB8PdUy7/oU87vKcE18EFVw0tKKvn2vqLxGHJWZNN+oWB99qr6r2y2dyLYLB
	Ruvh8VusPDi9SHFiAnRr8ypYIXOcM+MQPjXbsJpKOiLLeAaLpTer/ZLJBw/dCut5NoRYzgO0JX9
	GNgQ08f0oa176d1n8xrFL1HMIl4N+BLFj5m4PRzJd8l+F+Oux9+VNDYvzJxIEGEFaSPkBohZ6+P
	nNNILmJVLa5P1ldCebCpydMT6nK0RHDMhclPEBVBXdzvJte+RpGPUfQfi6mlGiQGndjUcQT99u2
	zH0aGpwg0QrJ7JegGoECO9DKQKBP4HgtsLB7sggenQE/tyGKVF4t6WhGmF4EyDH9wqMAG9g7Ttr
	UnO6r3CjsPkol1hIpEhMsRh38e0xUZdRv0Uk1laRpfZXMgZijdFVw8JCIy4y1DtDctOKl4gAATW
	r1e/IieEbDqAFO3CqT5nyXVaBq31YAT20nyAArzGOmQdhKAPBHWxUMxAdDHraepg7huiH6UeWmD
	/GpV0Wo1EcXw==
X-Received: by 2002:a17:90b:3806:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b5e064ab74mr9913529a91.48.1796710286769;
        Mon, 07 Dec 2026 22:11:26 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm1024073a91.2.2026.12.07.22.11.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 22:11:26 -0800 (PST)
Message-ID: <7c2d724f-1ec9-4cbf-8db3-95a1eb21013e@gmail.com>
Date: Mon, 7 Dec 2026 22:11:24 -0800
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] watchdog: sp805_wdt: remove redundant GPLv2 license
 header
To: linux-watchdog@vger.kernel.org
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
 Guenter Roeck <linux@roeck-us.net>
References: <20261208060628.92117-1-enelsonmoore@gmail.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <20261208060628.92117-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 22:06, Ethan Nelson-Moore wrote:
> drivers/watchdog/sp805_wdt.c contains GPLv2 boilerplate text in its
> header comment. Remove this text (the file already has an
> SPDX-License-Identifier comment). Also take the opportunity to remove
> the (outdated) file path from the header, which is bad form.

Changes from v1: remove incorrect text saying I added the 
SPDX-License-Identifier

Ethan
