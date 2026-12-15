Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372377;
	b=EnR6LWlfXTtnVxzPqRR1vSRDkH+rzA5NS5VoQpFbhc2LIMuokdbv+noVvAhyi/wg63Qy
	 Xr/nXaSCUGgQubQhwRfhQNeA8wSeBbEZ/Jt2kyJ930DAtA7C8GFPHaNZeHEG4K9U8oacf
	 yw37nsWdCS/G5KMC+IGVsMK5AyMDDpPuhEmtzbPrUfC5EXmNtYrAk0W2EMoMzWrc3LAG8
	 I96BU4vtz57tx3JJfS8wIboTMHVif5l47y1hGDRB9crhFQhOJa57TE9Y+9V0wpqaVyYK2
	 U3/+xYZWXhMTjeQHP5eNQrB9OP7EXzXAjEH+6G47EXbWpkBk27Z1JPuf1yC46yK6tkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372377;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dsynXeZf6NC7Kt0jCxCdhQCThSLd1obwg+ZpJxizONo=;
	b=XaCmF8h4eU49ToywM9HipRCrRW5Pczi/bVjRBrQtIvGjTfI2fwCpxuOHhcdPQ8fyG7Dm
	 HOKEGff2iVPamUPBrRtQXycicHpiKSXfXYM2tFREsNrp48GtjzZJRzTvA0Soev5jCfsCV
	 1QlV+9/L5sxIL25Ts5lADet/w2LE6byAdlJUr7qcXhq4obRpLVqctU7j17yiQKPxL8H+O
	 J8ZrVPs7fUD7VN1TMjhApplLbFqF9kLFh54TdoVMC9p+2rloEVbjOyCnzm20THB+iaeZA
	 4TDpgap/25vICO5PiZZvEKEmbhCSP49EEUtIcZWm/KjLqzYnGEofkOt6HzfvkYTuCkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I4X3HUDR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LTCOzbzc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7F1606A324
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7F1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I4X3HUDR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LTCOzbzc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372376;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dsynXeZf6NC7Kt0jCxCdhQCThSLd1obwg+ZpJxizONo=;
	b=I4X3HUDRLdm2p/VbZY7iJnbbLcpWsK78hQ45I//l4z4RQR9QZK+0N2NTmDd0rKiskdpJQC
	ObHwtatIQCBbM3c/GH/3QPFJ096BLJXIudfwLTh4Q14XvBEKjjv7fhJ0Zrx/Oe2ArmYhzh
	QOBbwN81SaZKzPaXq1LJNd7dal4KS2g=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-649-R7aN16I7Pu6obCTZF8bj6w-1; Tue, 15 Dec 2026 22:06:14 +0000
X-MC-Unique: R7aN16I7Pu6obCTZF8bj6w-1
X-Mimecast-MFC-AGG-ID: R7aN16I7Pu6obCTZF8bj6w_1797372373
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso1735705eec.1
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372373; x=1797977173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsynXeZf6NC7Kt0jCxCdhQCThSLd1obwg+ZpJxizONo=;
        b=LTCOzbzc7+v8uhgwPkXGzuOlzvtngIOh2d9GfIghvzv3hn2UcdNDNhG/LvE7oousg0
         C72z7NrLhUs2dvdF6uz5s5V3b1BKIN3M8cvWGWN0TUe5XjRgL+gHDgcaGN6p6QKesfRn
         q1fra91F/G8oM4cvHJvxlBypptmuSwFldFV+mN3K6SvbWCIM4cgRuCADeebWJyA8yXaF
         qYR3Z3ZRFbjrVXQVPsiZ/NCg6sg9aQl7g5fLrD/ehUyff386+PU9VxoMFqUp1pTO3nLJ
         LK7IgR3ytRNdA5WakF59R/24P6Q8a2ghA1Tr80Xz2hSkQgnwi7RV+goD2BbHTHYRB3XU
         D97Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372373; x=1797977173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsynXeZf6NC7Kt0jCxCdhQCThSLd1obwg+ZpJxizONo=;
        b=0nc9iE/8QFV3Q+eag4vL6C8lHiZkVKvBj6xreTp9PotociyNMz6hQjb9HGxILjW05X
         RiHC6R9Oaonjs6DpX4Jc98I2ZgXw29PX8IHlCcgldzpg5wawT8FuTgmKF/1DwyruDEAr
         zHRLGztkVkDzNfkzqw1/IEBV6rtieHf6W7CHAxNxKa/wbONcbdCp5EMBkqTgz4qJKn7U
         MghEmKWM1A0nPIcOz/O8Set2V/Tn8JTIr5lm5KYEZg/WZsY9JfObHqoP7NkLBbWeSjCi
         YhYTp79qTE5Hc2ezVzzTZTbI17qLAoGON3M92AtMDJqfUAlzpUusQ0rVCk4kV/3AIoEm
         NrIA==
X-Gm-Message-State: AB4q+uF8iCXySIuYCyXUfGdO2yrpn/LEGgSDkSuyf4BzmP3ee19jbY1P
	PnuNGFgw7PCxcHVxVCsZEFRo5KSasELvfyA+/thCVysspjOVz+w7vwK/IXc8r99xZ8N1aTlQMYC
	i6m1xxCAlSzXPrjhaEfIhmbnwc3plRH4mNqKRcONNUsQOjOiVjtT38Qh92ecPn/3tkK7V
X-Gm-Gg: AZFdTZcZHKJLT7F6Of8GPYCGmOttteAfnskwx3a/9ISXuG7r/o0qUhsGCLNXYblvRz+
	gqO3uyPfpiTWi6QcBjm79pCFOqRVEr4KZ3/KPe2SVhgfU52rKz6hiXLiiROw3+8klixXAj9hlJj
	xHXboTM5BtndWuI6kkw0+iwR0GgaiTJ+rk9pfSRdUJYuEbe3W6YnvzI3pURcDbZu7b3dzmilqnv
	A3DfJ9XuxoY8P/vfvpJk7n21zfOgIful8M59ckCPSLQuH2JJBw/eoRNT7kHwOXKaBdmO2Y/lrVf
	0cdbFIoFZsvOKKVKogPifUCXFw7vaB/oQ9qI1r3+BVcmLKHRKf8ChckGVK96tmM59q+CHVDdh2n
	rvbj1rWde1JRRtT78qRx+pp1KTkuP43ySGmNikF79H150YV3V2XgwxLDm+5ssATtDHQL/ycWy7C
	zPob5f6p5JpQ==
X-Received: by 2002:a05:7300:324f:b0:383:600a:4577 with SMTP id 5a478bee46e88-38a543d9f34mr927436eec.23.1797372372865;
        Tue, 15 Dec 2026 14:06:12 -0800 (PST)
X-Received: by 2002:a05:7300:324f:b0:383:600a:4577 with SMTP id 5a478bee46e88-38a543d9f34mr927394eec.23.1797372372338;
        Tue, 15 Dec 2026 14:06:12 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:11 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 5/8] python-linux-procfs: Add a make test target
Date: Tue, 15 Dec 2026 17:06:01 -0500
Message-ID: <20261215220604.1322180-6-luyang@redhat.com>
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

Add a test target that runs python3 bitmasklist_test.py, so make test
becomes the standard way to run the test suite.

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 Makefile | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Makefile b/Makefile
index a898501..afd501f 100644
--- a/Makefile
+++ b/Makefile
@@ -11,5 +11,9 @@ cleantags:
 pyclean:
 	@find . -type f \( -name \*~ -o -name \*.pyc \) -delete
 
+.PHONY: test
+test:
+	python3 bitmasklist_test.py
+
 clean: pyclean cleantags
 	rm -rf build dist *.egg-info
-- 
2.56.1

