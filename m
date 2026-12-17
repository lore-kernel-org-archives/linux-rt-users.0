Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540082;
	b=JnzuCJALSHvViBCAhd+vXgyElOXjH4RQ4meZ3S8IE/gVUSMsSz9TNdLfe9sa1kknCgwi
	 SEDa2sGeuAFwY49WU+XiwYFvge85j0rdBs/aYX0oWumtLFPL8BrR/uE+SAV4K6chd2jO8
	 5P17787D9Hm4MJZZGCICotJQiV9834jv4pZA4aBwnLQr61IbEPIS5XmNVPDy6yyFSbop9
	 kCMTeE0gROQZVTnzk4zIdfQEzRZds3N/olcKOjKGcU3kDT3v4a00SwjQXxx3Cqdu5k84x
	 8kj8DfJxMdhmHO4wUUjx/0K8qprDaJ/IbGEW//F2bM50p8UrD4BPZ5e/BHr2CV9nGDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HQtrAoeR/v8xhP7x4ERxPVZ90eXdjoTWgoBu6TZDmaE=;
	b=IxHTfXSgXMb9wwEKctRaBO+lkkgSdu3yHFRUF62Dw5hgmPv1abWV4taFFSuGGf6F4Zmr
	 hoWFWXL9XdnIT25S0APxiZ+GJPRIReTn/Q+PneQyK+aorY9W1RtcwKxug1K4tJjKVvs+o
	 fPZ2pvlENbX8gg1a9NpUBFXmKl19oSMjZbeqo5jRfPAt9Kpnr85bnIXjh9AcQmY1o3y5X
	 b/WN5fM1khZjDa5KhHewI/3Z33mdp4jNjsQLa3cKIVAmI8zx6ppDrNaQPGhjColcgiL6O
	 GotzhgLm7Ahuh8okOeJYp48C59pBJaGlNcATeIBb3QSdygu/ma8dasKmllgniSpgYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJU6HhHN;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66612606A31D
	for <linux-rt-users@vger.kernel.org>; Thu, 17 Dec 2026 20:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66612606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJU6HhHN
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9245325b810so11269586d6.2
        for <linux-rt-users@vger.kernel.org>; Thu, 17 Dec 2026 12:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540081; x=1798144881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HQtrAoeR/v8xhP7x4ERxPVZ90eXdjoTWgoBu6TZDmaE=;
        b=BJU6HhHNSch7VDU4/zFAGABLlX+ZIG/nUpMbpcpHsL57I94xdUIlhmNeiN4bhdSQ26
         YuNaYZsvxTskncm4EZZMr/vluTXM+Nj8wT1CIzeOsF0hfWUjHXetjGRiimp0SPO3Yq0J
         +sgBTFhvg7PPb3RUwMRBrjkSx/cqFSvyMkQr3T/ncX+IR+KRzwL1NSyStzIvxo+HJJFp
         BSupCmUJKatO05rs90pM2JDemG62VzQTqRgDGGa9i959U+J2pNjBtLNl5WfNrg9lQTBR
         1yEz5doa6wH76DQ08do4/w3yqeP/m+iCkt8X16l3LieZy3HtUSiPBiVJd3TkyUYnGmdd
         fHLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540081; x=1798144881;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQtrAoeR/v8xhP7x4ERxPVZ90eXdjoTWgoBu6TZDmaE=;
        b=0yJ3YCXdt/fxZnF7r7BYfDiSvPC1K9QJqUzx1pNYxkmtchFbPfMIbqFioAn9MswEWz
         er6GFep1xZj2cfTp86haMfAFkbYe8l7dY9bjjbqVCpjbb8Vvj1ECqdvulwoNcm5DjheQ
         ZoRUPwbncKoDw3VcxE+2jNskXh2fmNeysbocBElKYzfOSHDCZs3MJ/lhmRMMlmQV+D+9
         TxK5gCkw19z4E+mZI6A4/UvMcdHCTf1lrTPR4XNibrz3u152flh9lJ/ZCIBdL1WEw0US
         Va3YfiMVqwSPfAUWs7zMUsxsxqiEJdnmgY6bXTruh/ZIqdCuxYHjIisHTIgCq7VYyLPc
         xkCw==
X-Gm-Message-State: AB4q+uF1DSj5QYl5sne6NjhbPWDDYjJWF7p1h29tBmTNV1n3Vl8f15SL
	LwUhFumkyh55qvbdfmTv0fYBCLJlit37A3wywnj8kV+oC9CPKswYLPaz
X-Gm-Gg: AZFdTZd3jzArBVnQW5UqAFGeWo5GNV2DWNgyKHJKrpLUUfBU9tdOJQUWhqyduEYZWR2
	aAQ8BGQrISLFztlrTvpPi9UlE/2m0/4kkzLpMq4Xzpx1inxKMajdzhd8VbRGrry8pURyUU/bCxb
	Tmrzo8IpbRz6AmwKGvuz69EiMNanYC31Us23f4cZFUQ1L4I3m0d25Io6acAjUhpKU1GfbW6HKmF
	x4WRgiL4h97QqkAmH8cNbPnLk8vAq4aXrCXl9ByDFUy7XrUiCNLAI/ZHBIBUrC0gBidlQpu8Cd+
	ySu+1Ij2MEja/2o6FLrnx/HolebAaV3jxQNyQk5E6jtTnHVg0+0mJP6W06aneq2Xx7bl9OqqS6Y
	khsNrnDOAn9gtPERymosJJr7IhqjJbdLc4CndDQuXU6UDDAr4B+z6mN4PFarX38coBq90Jk8F9b
	Nd9CLV/lSkljZC6l/9MFnGrqJwiBDg03lHQ6JOBfew9bV8ggKm4A61UE6NYt78upQPCYCwcMH0o
	peXAwoiykXcnHINA6FVPOaToUCqryBF6dwffx346BiIXyo97tGQ/xLRCa2jTuGjc7ZsxD0A0rj/
	bYdvbdP0WLLOt6yxC4NHiLWoqF7hL+0agP6f28Oap4IQTmauam7o1bDQ3R6iBbcrVPJVAjimZ3h
	ym3f4QRpYmWsmPwPOX5Iw/vIoC/9ExAnEdA/906LajqLjsh1D+DI0eZRnILipfT+kIxcpa6vUXF
	MkSd8vOEZ7w57fGffUnTPYU9waiyORbccs5YNS9hzRLRXUw5+j+w==
X-Received: by 2002:a05:6214:d83:b0:924:3251:7f75 with SMTP id 6a1803df08f44-924535ecaa1mr57890086d6.43.1797540081372;
        Thu, 17 Dec 2026 12:41:21 -0800 (PST)
Received: from brigit.redhat.corp (bras-base-rdwyon0604w-grc-08-174-88-40-130.dsl.bell.ca. [174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243d9de52asm42346106d6.36.2026.12.17.12.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:41:20 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Chris White <chwhite@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH v2 3/4] tuna: Handle thread EBUSY/EPERM and aggregate unmovable IRQ warnings
Date: Thu, 17 Dec 2026 15:40:45 -0500
Message-ID: <20261217204045.65888-1-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211213023.6516-4-chwhite@redhat.com>
References: <20261211213023.6516-1-chwhite@redhat.com> <20261211213023.6516-4-chwhite@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026 13:30:22 -0800, Chris White wrote:
> tuna: Handle thread EBUSY/EPERM and aggregate unmovable IRQ warnings

    [jkacur: Reworded commit message to drop references to the save/restore
     patch that was removed in v2]
    Signed-off-by: John Kacur <jkacur@redhat.com>
