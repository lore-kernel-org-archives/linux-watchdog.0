Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351956;
	b=GOfIAGKkf3BdX2dChM5ujL5l3R98tyouI4c9YumEFGbNVsUbbCyzCM2glJe1vQxoljFp
	 VJ7/GVVeo5302/F+10Sn/OMhZeSF46tJ90rdkUfIeyU3cRW8+RDwFPBu8Lb9apt9o+UqB
	 Y/6eeenAgRu/7OT0QCEU+jRKP1qvbIvJ6DeahCyboSZg8FBy8tHlLCf0+hjKRiZ/Sv1Ip
	 JAqK5TPfmGRF9+iYQLncMyZuQYm+v/AzyTFwr0YuMYVpEOsaEg/o/97INlJyB9eLm+mvE
	 mlI1upOfhMmi1dvBA4Hz8qus8SVqgknmhuuKy6ukQqvkxj/r6eHWpyyKuukFTmfEWuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351956;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Last-TLS-Session-Version;
	bh=R2+SdN3PCVLFXXZ0R/kVyPVaPdq5zzYxpkEFzMO+ae8=;
	b=Tku1iA2a/cp9mRzgAAYSEBLK0FhrPCkW692OkNFIWpEQ/pgxtk4MXTaer8gyrmc1qDaj
	 n4rPbEfXGPW+FU2G3UCSuCq/5MISFnDKBIbBU4tWnD49Thr++duOhjaKaAvV/7cXAmDtv
	 tFai9HdWoRRWM9E2bBe/4OK4SmCTwLwIHDvh1lYd4hidKNzs6cyH+NcGZ+BTyRC/BsSa2
	 5KQcjhZeOoxjOLm1XI1TP17AZ5T9WbIGiszmHn4H2IdwGH9htP8TdrT5ud+GIpO7UoLOj
	 bkmG5eajaD3VPptsIiEBlNr1LJqaHFUUGMyC5A/OF8J7E4MJVmHweXVYXoUPdbjP7Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="oZP/dhxJ";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006C5606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 16:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oZP/dhxJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 95A04C07281;
	Tue, 15 Dec 2026 16:26:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D3B7260080;
	Tue, 15 Dec 2026 16:25:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D7052103C10B3;
	Tue, 15 Dec 2026 17:25:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797351949; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=R2+SdN3PCVLFXXZ0R/kVyPVaPdq5zzYxpkEFzMO+ae8=;
	b=oZP/dhxJ20/LxJEdM8KAERMA5VwF3X3JMZfb5LiKYwnNTeo8s6P/7ceBmn2x2DNcMDa+8z
	CFskLxQmLcaBxgKOeegjzbCOqXDZYWBbAtCtMATjjBkjB3diU/u+VlS6th+ocPMKbo7KZC
	itlYy07mns5YAdTqQUgiuob12n3sK3wGxXHxtaGqL3Nc1ZHEK7/qugrcDEQSeF8cMJrJSA
	rpN4mDT50WQkgjxRXPFEug1V65TPwNTOaoTpjWhSFg2PUqILtKqq3aOKj/ccvmmwvzmRoz
	23IUO+vFMjKzCGDNi5wBjzxml9Iwt2IGR5JzyjCHBYL3zD4CCzUHvvdAlCnDxg==
From: Paul Louvel <paul.louvel@bootlin.com>
Subject: [PATCH v6 0/6] watchdog: w83627hf_wdt: Convert driver to the
 driver model and add minute support
Date: Tue, 15 Dec 2026 17:25:39 +0100
Message-Id: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XS0U7DIBSA4VdpuBYDp3CAXfkexhhgB4ex7Wy7T
 rPs3WXrYjaX1MuT0K//oT2wgfpMA1tVB9bTlIfctWXAh4rFjW/fiOd1mRkIQGFkzfe2RjCb9Lp
 fjzw3276bqKF2HHjwUKOS2qyRWHl+21PKX2f7+WWeh114pziewMuJnj535aXjfIwFPxCPXdPkc
 VUJsJRcdEgOpTOlwFoTRRIOFCg0Dpz1niy7jl1Vc6rQt6ltHFECrrnzQmJIJroaV5Nip7RNHsa
 u/z7fwiTPJbMCamHhSXLBjQykknaU6vQUum78yO1j2eAUdTH0f4Yi52VQZMGZG+PUNsF1Dy5ZU
 KzyCbQHj1EA3Fv1ryWFWNytLpYlMEFLq52me0tdWYs/xqSKFTBhQOGdRry39JUFYsnSxXIiACB
 aleKf+zoejz9QyCUX0wIAAA==
X-Change-ID: 20260713-w83627hf_wdt-improvements-ba2364157d6e
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>, linux-watchdog@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797351947; l=3999;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=LwKqgZsE1nr2epHpi5dlf188fHd6AK9OsKjzyHAzYvA=;
 b=4+0/qwaELe6hGUkP5h4FI2WFq9P8j0xYP5F4GOZw7dww2CZGjZfT6bSYQLydwj0sbfHQDayBP
 qG/O0CV7kCPCH43i+hiX3VJicmaE8GmmzS/KvfYqnCow0VvxX+WtrQD
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Hi,

This series aims to improve driver readability and convert it to the
Linux driver model by means of a platform driver.
Furthermore, support for minute-based counting has been added to allow
timeout values longer than 255 seconds. When setting a timeout value
that is not a multiple of 60 seconds, the value is rounded up to the
nearest multiple.

Notes:

  - PATCH #1: I could not introduce a macro for each hard-coded value in
    this driver, since some datasheets are not available (to my
    knowledge) on the internet.

This series was tested on a x86-64 board featuring a Nuvoton NCT6126
Super I/O chip.

Best regards,

To: Wim Van Sebroeck <wim@linux-watchdog.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
Changes in v6:
- Added a patch to remove the 'early_disable' module parameter which is
  no longer needed.
- Added Tzung-Bi Shih's Reviewed-by tags, fixed a nit in patch #3.
- Re-parent on watchdog-next.
- Link to v5: https://patch.msgid.link/20261020-w83627hf_wdt-improvements-v5-0-90b226684fc7@bootlin.com

Changes in v5:
- Dropped patch #1 as it does not fix anything.
- Fixed nits and style problems reported by Tzung-Bi.
- Link to v4: https://patch.msgid.link/20261013-w83627hf_wdt-improvements-v4-0-b6f6b60a9566@bootlin.com

Changes in v4:
- Squashed last commit into patch #2.
- Applied suggestions of Tzung-Bi.
- Added one commit in the beginning of the series, fixing an issue
  reported by the kernel test robot that is present in an older commit.
- Link to v3: https://patch.msgid.link/20261004-w83627hf_wdt-improvements-v3-0-8e27b518595e@bootlin.com

Changes in v3:

- Drop the platform device resource for the Super I/O configuration port:
  claiming the shared 0x2e/0x4e port could break concurrent
  request_muxed_region() users on module unload (Sashiko). The port
  address is now passed via platform data together with the
  configuration keys.
- Patches 5 and 6 are merged into "Store Super I/O configurations in platform data".
- Validate platform_get_device_id() and platform_data in probe before
  use.
- struct watchdog_device parent member is now assigned to pdev device
  instance.
- Re-parent this series on 7.3-rc5.
- Remove the dependency in the cover letter since it was merged.

- Link to v2: https://patch.msgid.link/20260726-w83627hf_wdt-improvements-v2-0-3645a2a6c022@bootlin.com

Changes in v2:
- Initialize res stack variable in PATCH #5.
- Reworded PATCH #1. Describe the introduction of BIT().
- Remove the usage in PATCH #8 of goto in error path.
- Dropped PATCH #9. Squashed with PATCH #2.
- Link to v1: https://patch.msgid.link/20260725-w83627hf_wdt-improvements-v1-0-4e9a1b4e8297@bootlin.com

---
Paul Louvel (6):
      watchdog: w83627hf_wdt: Replace magic numbers with descriptive macros
      watchdog: w83627hf_wdt: Convert to platform driver model
      watchdog: w83627hf_wdt: Move register offsets into driver data
      watchdog: w83627hf_wdt: Store Super I/O configurations in platform data
      watchdog: w83627hf_wdt: Remove manual watchdog refresh
      watchdog: w83627hf_wdt: Add minute mode counting

 drivers/watchdog/w83627hf_wdt.c | 457 +++++++++++++++++++++++++---------------
 1 file changed, 284 insertions(+), 173 deletions(-)
---
base-commit: 028ef9c96e96197026887c0f092424679298aae8
change-id: 20260713-w83627hf_wdt-improvements-ba2364157d6e
prerequisite-change-id: 20260705-w83627hf_wdt-nct6126d-9a016bf7c936:v4
prerequisite-patch-id: 1162062ebf31e7c2c70ff52b79118b67b00c396b
prerequisite-patch-id: 9638243b3ade2a4e9c3e94664343b235e5cb806d
prerequisite-patch-id: 73803f726f2fab91516b429f79a59c2d3a574cfe

Best regards,
--  
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

