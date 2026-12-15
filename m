Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372373;
	b=1OTTGGrJKOYu8FbXuCWpjKqaKAI78dOMdgt25wTSq74M7nLr5JEuN9GhCa45/Z3EMY7n
	 ukxtW3wjFCJga7WCEh/qBCjTZWPjXdGHuF/RMZbTVLXp6opETd3xGn6tMCtE3ZPwJlkiQ
	 kyvsGbPjJ8i7ufj8aRBS63BkS6xxx4KYNm5aWsh3qcv2Ro90QV8rpHyf6lcPs5UKWze0L
	 902VPEjzV6YUqfEj9czDen9yPpg07ACR7zPIKZo2CvQ/8BONq39N5faTCenZHWWx1Vpq1
	 JjnWosd6+717DXyglK/MPg4VrJ+4U3GdUNC+nMntzltTfC27U0QF+V4yuLGcf5zWwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372373;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LguP0k1zclTk3dsccLhHmFMTtzB8Br76R1HFSD2SoL0=;
	b=G+2S3lIiggE/Fubi635z1HH9m26L5NxdyxN+LWoy5MU5klsGcO77ZvD9Y0fYwm21j+Wc
	 cdIVB+m8TGfZqwpATqKWicmEFEvqSMvsPvls5v5Yrjan19dDmzBc4pdQHiHEabj6aJ9v3
	 w6rsbSUVsqJ/7HlTSM/cpAOtOrWhHp531qjsIqSjdP90ltx6PAmc4UM802abpl8GA000f
	 AjglTUtN95WOEW5JB0H5RAjAKSTz6TXJ7AebQytv57Vkcgbl73F4Jr2TRhN3VUgFlPUkC
	 IQsVh4bsi0Ll66W/wC4tCkdMngFzK2f7fpM8iYwZxD3oHt8C3d4hJZbnkEsNZyRHZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BndYuUsK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CTmrP+77;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5ED2606A324
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5ED2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BndYuUsK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=CTmrP+77
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372371;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LguP0k1zclTk3dsccLhHmFMTtzB8Br76R1HFSD2SoL0=;
	b=BndYuUsKYUM0C2JdDPTuygEHb2bCGWn9EYHCevU++trLMEpVZIZuOltxAlGgGBgq0vPOU1
	SA0tP/W10hvprIrtmHJVm4SwPMn8gV44SAw+1XmRAw5VAYH39GIk8sWwMQao0NW0Pd9QHg
	0MqfHb5pde8Ng9aITeWeRozszV/tP6M=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-uBCjcOM3PoKkTfeSUlbOTg-1; Tue, 15 Dec 2026 22:06:09 +0000
X-MC-Unique: uBCjcOM3PoKkTfeSUlbOTg-1
X-Mimecast-MFC-AGG-ID: uBCjcOM3PoKkTfeSUlbOTg_1797372369
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so2994714eec.0
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372368; x=1797977168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LguP0k1zclTk3dsccLhHmFMTtzB8Br76R1HFSD2SoL0=;
        b=CTmrP+779utz/fS0dIIG25PXZJqVkqyaGY04VU5tHp2OQ8qHQkHkkEKd6KdxS00CTD
         BzS/Baj9v5CEqneBNUVzTp70x/YfjldS2TsRPF4zmQSJlKFuio4lfa6ndxVqWsrqAKxR
         IFpz/tAgT3cQYpazFHgGMGummEYzJhYEhDeavNbKqpHZ/m/dFa+VAXiUUEnitFm2KJrQ
         y9QyAv5utZwuBo6oHoed3UkxwZWVO0xfgVpz5pS7FT0FBz5TWRTIAXFTaYYfD2P7+vHS
         Yz/iZ0stGm2agy07XU9K5es1S1g4PJjgBXa2e4TsL0lY6XeXdsTHQ84NVkzoKEfU0KUG
         ShhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372368; x=1797977168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LguP0k1zclTk3dsccLhHmFMTtzB8Br76R1HFSD2SoL0=;
        b=E6g1cmw8GW/a0m8wYfKZuwH6LFw0f10wzFG2Wf5iU6tEn6irNTbQXe6Jrcb2ugAJcJ
         N/FIhO/fpgwkEOAKStTg3oUPP7Lg/rQ6Mop1suMWPe7QIScggyqelKmWSXn8BwMEl6vD
         EPuUXHCdpgYd2TCEhPTRCQCqcGp4PbCihfSrH6nLOhwlCesOAHjah9pbyHvSHbq18p+7
         anHWSxxYXNazIfFVaZp+7zRQFgZi6Sd2mh4UstIubWEhe6JT0zOLHWTGlXOVidI7tvwQ
         RrZnHtLm5TZ/iaRdCyvicZTnCbJ3Tnv7DKbbO0V2YrMaNoU5KfpC6mlRCRj/J3lLf5GX
         yBgw==
X-Gm-Message-State: AB4q+uH4jLjT8QpzjBDHhlH1j3TLErDSn3251Kl9kMnyHvH0oWd0eLns
	jjS44BdJGCVSq+ImEL+VWBJTpfS7ox1APt+fLohijuYl6d7wcpztK2PMtRpLQ7Kdn1oELHBSHzb
	uS/lSnk6/XxaWrM16mCw9ecYCSdqqXs9s1CI3t++KK591XhypIEuLpSEfJO3YT2n2BvtP
X-Gm-Gg: AZFdTZcErEOLMQLG4P53mac+3I+Qoq3Kd1iu0uysA5FEIDP/YTaK7klkUQc1eT1MjJ1
	Mm9WUMmb1cO5ODM30NuNGqgEs+5uUt2i6Vg5qNJZxag72B1LvpP0CkvNxExu0uafPd/25VeYAvB
	SdHZUnKG37+nxja6kG6qd3WfwEzH9KTVb6ZRJfVL0RKqaaiTsUnpsbNranTw0mtCwsGxX/L204g
	QaM5fCI81CtFfEAeisQMfeNmOY52Tyl1I0vfooaSlWYjPhY5yREOFY8UVtSrfj9IDPCggAyexER
	NBtZbtxpQQQ3jhgjQf2ul+wwe6OzAv4KzxxrxIWYKMniZCyfH/SQQzHJ0F8Z/fsOKdsPRuasIWx
	BWoVw85i132jlPnqZ4t1c+7fdlLhW0HYfHwxFrHpmyPZyz+iWNbbDb9LBUVjpkMiTz/3dE6QusP
	vtqcyRYPel9w==
X-Received: by 2002:a05:7300:7fab:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38a545dce79mr937818eec.11.1797372368519;
        Tue, 15 Dec 2026 14:06:08 -0800 (PST)
X-Received: by 2002:a05:7300:7fab:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38a545dce79mr937773eec.11.1797372367882;
        Tue, 15 Dec 2026 14:06:07 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:07 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 1/8] python-linux-procfs: Add a README.md
Date: Tue, 15 Dec 2026 17:05:57 -0500
Message-ID: <20261215220604.1322180-2-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-1-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

pyproject.toml declares readme = "README.md", but the file did not
exist, so setuptools warned "File 'README.md' cannot be found" and
the sdist shipped without a README.

Add one covering the library, installation, the test, and a
procfs.pidstats() example. The setuptools warning is gone.

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 README.md | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 README.md

diff --git a/README.md b/README.md
new file mode 100644
index 0000000..3f33c74
--- /dev/null
+++ b/README.md
@@ -0,0 +1,54 @@
+# python-linux-procfs
+
+Python abstractions for the Linux kernel `/proc` filesystem.
+
+`python-linux-procfs` turns `/proc`'s raw text files into Python
+dicts and objects, so tools can read process statistics, CPU
+topology, interrupt counts, etc. without hand-parsing kernel
+file formats.
+
+Author: Arnaldo Carvalho de Melo <acme@redhat.com>
+
+Maintainer: John Kacur <jkacur@redhat.com>
+
+License: GPL-2.0-only.
+
+## Installation
+
+```bash
+pip install .
+```
+
+Requires Python 3.9 or later.
+
+## Testing
+
+```bash
+python3 bitmasklist_test.py
+```
+
+## Usage example: list first five processes
+
+`procfs.pidstats()` scans `/proc` and builds a dict of every running
+process.
+
+```python
+from procfs import procfs
+
+ps = procfs.pidstats()
+print(f"{len(ps.keys())} processes running")
+for pid in list(ps.keys())[:5]:
+    p = ps[pid]
+    print(f"  {pid}: {p['stat']['comm']}")
+```
+
+Example output:
+
+```
+573 processes running
+  1: systemd
+  2: kthreadd
+  3: pool_workqueue_release
+  4: kworker/R-rcu_gp
+  5: kworker/R-sync_wq
+```
\ No newline at end of file
-- 
2.56.1

