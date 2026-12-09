Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820278;
	b=tOLIh8NY7NAeODumKKFF/7apFARSjt2pbg0aJw/yo3gLSy2+mwvOyGBrTqdzCqQttzms
	 ItZPdMN1TwIFJ4rYXjhql7h85bZ3vichvJwWcuFH+/TZ423nve2vE0GB3gqqrbrOxinAd
	 22ZjdUFuZUki+00hqZSmtZOtuRvxxwGbaDUxgwQP2A8Q4fzXFrqGpNRr3UlN6CWXOWXVI
	 Tx1D6QkMIECvw3xAFRZD1DY1lKMgvHsiyF+loy/JkmQRWGxFdGDohkqcgOjvomRJpT3ia
	 PRh3iZ5TP+qfTuV5Prf5NSCiFOURG5jIvEv7YSAva3rDZ46Tjstx9ArEuIvJgWglTlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820278;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=2TBjweeBGxPawPUPQIy8GWSTxw9NtFyR5OwvMCbKZGU=;
	b=wjj2q8E0OhzCMlNz85orhQXTUhuwqrVPZLVprj9r2h6KbKF6dYkluf8mlC3A+VXgiAMT
	 5tsXEScXCTH6KMb+q9wTnPK15uXV94/rYCUa7dgn1W2H9/D5EbxnU9a2/lMeU1mquzry0
	 D/Oo7bu+JLvskYTfqYQCUSLFdANxEE29aH7VIortoM4Wqs3oxp30GCewFiTYLZ28vWQAw
	 6Uvetx5G8PEF3lakgExWOVAHidMFnbiSG31J9QntwRKTMmMwParu9vvcxmXUNOcfCv17+
	 MaSKLgSlsvGlgEkJnItkLk48WfrWVIG4AOPzKGEdRvLRBj7c5H1BVa7xP7x3v5R9ISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NmZJRUAc;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BEC606A32D
	for <linux-rt-users@vger.kernel.org>; Wed,  9 Dec 2026 12:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BEC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NmZJRUAc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796820276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=2TBjweeBGxPawPUPQIy8GWSTxw9NtFyR5OwvMCbKZGU=;
	b=NmZJRUAci+9/WwAHjRUD8uHqhd6nF/YAZb+f7xAg5O5qrr21tS8sNysBtYnmeFF3SvQdcI
	9IGhRIgxj6DJCTddumh+NxKrtYhVQkBCcY28nP26P0FwHcjhtNoVKXCZHvHlKTQg+RlV5n
	sF6o9Fi8zUKqW3I4DquSRTzWp9BWKlY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-596-jcSe8snxPLauS3jqmjJIug-1; Wed,
 9 Dec 2026 12:44:32 +0000
X-MC-Unique: jcSe8snxPLauS3jqmjJIug-1
X-Mimecast-MFC-AGG-ID: jcSe8snxPLauS3jqmjJIug_1796820270
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A11ED1831ECA;
	Wed,  9 Dec 2026 12:44:29 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9176DBA7;
	Wed,  9 Dec 2026 12:44:28 +0000 (UTC)
Date: Wed, 9 Dec 2026 09:44:27 -0300
From: "Luis Claudio R. Goncalves" <lgoncalv@redhat.com>
To: LKML <linux-kernel@vger.kernel.org>,
	linux-rt-users <linux-rt-users@vger.kernel.org>,
	stable-rt <stable-rt@vger.kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Carsten Emde <C.Emde@osadl.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Daniel Wagner <daniel.wagner@suse.com>,
	Clark Williams <williams@redhat.com>,
	Mark Gross <markgross@kernel.org>, Pavel Machek <pavel@denx.de>,
	Jeff Brady <jeffreyjbrady@gmail.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Luis Goncalves <lgoncalv@redhat.com>
Subject: [ANNOUNCE] 5.10.275-rt171
Message-ID: <axlNK2ztQ2Uz8J5S@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Hello RT-list!

I'm pleased to announce the 5.10.275-rt171 stable release.

This release is just an update to the new stable v5.10.275 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.10-rt
  Head SHA1: 7e969ba4cf2e31d3b9651215b29b633c785fdd63

Or to build 5.10.275-rt171 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.10.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.10.275.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.10/older/patch-5.10.275-rt171.patch.xz

This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.10-rt-next/v5.10.275-rt171-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

